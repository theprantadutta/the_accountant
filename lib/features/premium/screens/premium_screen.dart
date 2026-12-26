import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/data/models/premium_features.dart';
import 'package:the_accountant/features/legal/legal_document_viewer.dart';
import 'package:the_accountant/features/premium/providers/iap_provider.dart';
import 'package:the_accountant/features/premium/providers/premium_provider.dart';
import 'package:the_accountant/features/premium/services/iap_service.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

/// The paywall: the landscape and what Premium does for you, then the plans,
/// then the questions people ask, with the purchase button always in reach.
///
/// Every price, saving and per-month figure comes from the store; a plan it
/// did not return is never shown, and nor is a comparison that needs it.
class PremiumScreen extends ConsumerStatefulWidget {
  /// Optional name of the feature that triggered this paywall (e.g. "AI Chat").
  final String? triggerFeatureName;

  /// Overrides the default heading.
  final String? customTitle;

  /// Where the paywall was opened from, for Analytics: a fixed tag such as
  /// `settings` or `ai_assistant`. Through the `/premium` route it comes as
  /// the route's argument.
  final String? source;

  const PremiumScreen({
    super.key,
    this.triggerFeatureName,
    this.source,
    this.customTitle,
  });

  @override
  ConsumerState<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends ConsumerState<PremiumScreen> {
  /// The plan the button will buy.
  String? _chosenProductId;

  /// The plan a purchase is in flight for.
  String? _selectedProductId;
  String? _errorMessage;
  bool _purchaseCompleted = false;
  bool _emptyStateLogged = false;
  bool _unavailableLogged = false;

  /// Where this paywall was opened from; see [PremiumScreen.source].
  String? _source;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final routeSource = ModalRoute.of(context)?.settings.arguments;
      _source = widget.source ?? (routeSource is String ? routeSource : null);
      AnalyticsService().logPaywallShown(
        source: _source,
        featureName: widget.triggerFeatureName,
      );
      ref.read(iapNotifierProvider.notifier).loadProducts();
    });
  }

  @override
  void dispose() {
    if (!_purchaseCompleted) {
      AnalyticsService().logPaywallDismissed(source: _source);
    }
    super.dispose();
  }

  void _listenForPurchases() {
    // Gate every branch on a status transition (previous != next): IAPState
    // updates several times after a purchase (verify, refresh, product
    // reload) and the listener must act once per event or it double-pops.
    ref.listen<IAPState>(iapNotifierProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        setState(() => _errorMessage = next.error);
        AnalyticsService().logPaywallPurchaseError(
          productId: _selectedProductId ?? 'unknown',
          stage: 'iap_state_error',
          error: next.error,
        );
      }

      if (previous?.lastPurchaseStatus == next.lastPurchaseStatus) return;

      switch (next.lastPurchaseStatus) {
        case PurchaseFlowStatus.canceled:
          AnalyticsService().logPaywallPurchaseCanceled(
            productId: _selectedProductId ?? 'unknown',
          );
        case PurchaseFlowStatus.error:
          AnalyticsService().logPaywallPurchaseError(
            productId: _selectedProductId ?? 'unknown',
            stage: 'purchase_status_error',
            error: next.error,
          );
        case PurchaseFlowStatus.purchased:
        case PurchaseFlowStatus.restored:
          AnalyticsService().logPremiumPurchase(productId: _selectedProductId);
          if (!mounted) return;
          _purchaseCompleted = true;
          final l10n = L10n.of(context);
          showSunriseSnack(
            context,
            next.lastPurchaseStatus == PurchaseFlowStatus.restored
                ? l10n.paywallRestored
                : l10n.paywallPurchased,
            tone: SnackTone.success,
          );
          // Back to the screen that asked for the upgrade.
          if (Navigator.of(context).canPop()) Navigator.of(context).pop(true);
        default:
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _listenForPurchases();
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final premiumState = ref.watch(premiumProvider);
    final iapState = ref.watch(iapNotifierProvider);
    final isPremium = premiumState.isPremium;

    PremiumProduct? productFor(String id) =>
        iapState.products.where((p) => p.id == id).firstOrNull;
    final yearly = productFor(PremiumProductIds.yearly);
    final monthly = productFor(PremiumProductIds.monthly);
    final saving = _YearlySaving.of(yearly, monthly);
    final plans = [
      ?_plan(yearly, l10n, saving: saving),
      ?_plan(monthly, l10n),
      ?_plan(productFor(PremiumProductIds.lifetime), l10n),
    ];
    final chosen =
        plans.where((p) => p.id == _chosenProductId).firstOrNull ??
        plans.firstOrNull;
    final busy = iapState.isLoading;

    final features = _features(l10n);
    final info = isPremium
        ? [
            _StatusCard(state: premiumState),
            const SizedBox(height: 22),
            _heading(l10n.paywallYourBenefits),
            const SizedBox(height: 14),
            _Benefits(features, unlocked: true),
          ]
        : [
            if (widget.triggerFeatureName != null) ...[
              SunrisePill(
                label: l10n.paywallTriggered(widget.triggerFeatureName!),
                icon: Symbols.lock_rounded,
              ),
              const SizedBox(height: 16),
            ],
            _Benefits(features.take(3).toList()),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(child: _heading(l10n.paywallChoosePlan)),
                if (yearly?.amount case final amount?) ...[
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      l10n.paywallMonthlyEquivalent(
                        _money(amount / 12, yearly!.currency),
                      ),
                      maxLines: 2,
                      textAlign: TextAlign.end,
                      style: SunriseType.caption.copyWith(
                        color: c.muted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            _iapBanner(iapState, l10n),
            for (final p in plans) ...[
              _PlanRow(
                plan: p,
                selected: p.id == chosen?.id,
                onTap: busy
                    ? null
                    : () => setState(() => _chosenProductId = p.id),
              ),
              const SizedBox(height: 7),
            ],
            const SizedBox(height: 7),
            _Question(
              l10n.paywallWhatElse,
              child: _Benefits(features.skip(3).toList()),
            ),
            if (saving != null)
              _Question(
                l10n.paywallFaqSaveQ,
                child: _answer(
                  l10n.paywallFaqSaveA(
                    _money(saving.monthlyTotal, yearly!.currency),
                    yearly.price,
                    _money(saving.saved, yearly.currency),
                  ),
                ),
              ),
            _Question(
              l10n.paywallFaqCancelQ,
              child: _answer(l10n.paywallFaqCancelA),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.paywallTerms,
              style: SunriseType.caption.copyWith(color: c.subtle),
            ),
          ];

    return Scaffold(
      backgroundColor: c.base,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SoftEdge(
                  // The mountains reach the very top; the text after them
                  // must not run behind the clock.
                  inset: MediaQuery.paddingOf(context).top + 48,
                  after: 90,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Sky(
                          title:
                              widget.customTitle ??
                              (isPremium
                                  ? l10n.paywallHeadlineMember
                                  : l10n.paywallHeadline),
                        ),
                        // The sheet laps over the foot of the mountains.
                        Transform.translate(
                          offset: const Offset(0, -19),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: c.base,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(22),
                              ),
                            ),
                            child: SunriseContentWidth(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  18,
                                  18,
                                  18,
                                  0,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    ...info,
                                    const SizedBox(height: 6),
                                    const _LegalLinks(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!isPremium && chosen != null)
                _Footer(
                  plan: chosen,
                  error: _errorMessage,
                  onClearError: () => setState(() => _errorMessage = null),
                  loading: busy && _selectedProductId == chosen.id,
                  onBuy: busy ? null : () => _purchaseProduct(chosen.id),
                )
              else
                SizedBox(height: MediaQuery.paddingOf(context).bottom),
            ],
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 8,
            left: 12,
            right: 15,
            child: Row(
              children: [
                _Haze(
                  round: true,
                  onTap: () => Navigator.of(context).maybePop(),
                  label: MaterialLocalizations.of(context).closeButtonTooltip,
                  child: const Icon(Symbols.close_rounded, size: 20),
                ),
                const Spacer(),
                _Haze(
                  onTap: busy ? null : _restorePurchases,
                  label: l10n.paywallRestorePurchases,
                  child: Text(
                    busy
                        ? l10n.paywallProcessing
                        : l10n.paywallRestorePurchases,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(String text) => Semantics(
    header: true,
    child: Text(
      text,
      style: SunriseType.section.copyWith(
        color: context.sunrise.ink,
        fontSize: 17,
      ),
    ),
  );

  Widget _answer(String text) => Text(
    text,
    style: SunriseType.body.copyWith(
      color: context.sunrise.muted,
      fontSize: 14,
    ),
  );

  static String _money(double amount, String currency) =>
      (amount * 100).round().formatCurrency(currency);

  _Plan? _plan(PremiumProduct? product, L10n l10n, {_YearlySaving? saving}) {
    if (product == null) return null;
    // "7 days free, then billed yearly": only when there is a trial to tell.
    String? withTrial(String rest) => product.freeTrial == null
        ? null
        : l10n.paywallTrial(product.freeTrial!, rest);
    return switch (product.id) {
      final id when id == PremiumProductIds.monthly => _Plan(
        id: product.id,
        title: l10n.premiumMonthly,
        price: product.price,
        period: l10n.paywallPerMonth,
        description: withTrial(l10n.paywallMonthlyDesc),
        cta: l10n.paywallCtaMonthly,
      ),
      final id when id == PremiumProductIds.yearly => _Plan(
        id: product.id,
        title: l10n.premiumYearly,
        price: product.price,
        period: l10n.paywallPerYear,
        description: withTrial(l10n.paywallYearlyDesc),
        cta: l10n.paywallCtaYearly,
        badge: saving == null
            ? null
            : l10n.paywallSavePercent('${saving.percent}'),
      ),
      _ => _Plan(
        id: product.id,
        title: l10n.premiumLifetime,
        price: product.price,
        period: l10n.paywallOnce,
        cta: l10n.paywallCtaLifetime,
      ),
    };
  }

  /// Unavailable store, loading, or nothing returned: say so rather than
  /// leaving a paywall nobody can use.
  Widget _iapBanner(IAPState iapState, L10n l10n) {
    final c = context.sunrise;
    Widget banner(
      IconData icon,
      String message, {
      bool spinner = false,
      VoidCallback? retry,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SunriseCard(
        color: spinner ? c.tintOrange : c.tintRose,
        shadow: false,
        child: Row(
          children: [
            if (spinner)
              const SizedBox(
                width: 22,
                height: 22,
                child: SunriseLoader(size: 20),
              )
            else
              Icon(icon, color: c.negative),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: SunriseType.label.copyWith(color: c.ink),
              ),
            ),
            if (retry != null)
              TextButton(onPressed: retry, child: Text(l10n.paywallTryAgain)),
          ],
        ),
      ),
    );

    if (!ref.watch(iapAvailableProvider)) {
      if (!_unavailableLogged) {
        _unavailableLogged = true;
        AnalyticsService().logPaywallIapUnavailable();
      }
      return banner(Symbols.warning_rounded, l10n.paywallIapUnavailable);
    }
    if ((iapState.isLoading || iapState.loadingProducts) &&
        iapState.products.isEmpty) {
      return banner(
        Symbols.hourglass_top_rounded,
        l10n.paywallLoadingPlans,
        spinner: true,
      );
    }
    if (iapState.products.isEmpty) {
      if (!_emptyStateLogged) {
        _emptyStateLogged = true;
        AnalyticsService().logPaywallProductsEmpty();
      }
      return banner(
        Symbols.cloud_off_rounded,
        l10n.paywallPlansFailed,
        retry: () => ref.read(iapNotifierProvider.notifier).loadProducts(),
      );
    }
    return const SizedBox.shrink();
  }

  Future<void> _purchaseProduct(String productId) async {
    HapticFeedback.mediumImpact();
    AnalyticsService().logPaywallPurchaseStarted(productId: productId);
    setState(() {
      _selectedProductId = productId;
      _errorMessage = null;
    });

    final success = await ref
        .read(iapNotifierProvider.notifier)
        .purchase(productId);

    if (!success && mounted) {
      AnalyticsService().logPaywallPurchaseError(
        productId: productId,
        stage: 'buy_request_failed',
      );
      setState(() => _selectedProductId = null);
    }
  }

  Future<void> _restorePurchases() async {
    HapticFeedback.mediumImpact();
    setState(() => _errorMessage = null);
    await ref.read(iapNotifierProvider.notifier).restorePurchases();
  }
}

/// What a year costs less than twelve months, worked out from the store's own
/// prices. Null when either is missing, or when yearly would save nothing.
class _YearlySaving {
  const _YearlySaving(this.monthlyTotal, this.saved);

  final double monthlyTotal;
  final double saved;

  int get percent => (saved / monthlyTotal * 100).floor();

  static _YearlySaving? of(PremiumProduct? yearly, PremiumProduct? monthly) {
    final year = yearly?.amount;
    final month = monthly?.amount;
    if (year == null || month == null) return null;
    if (yearly!.currency != monthly!.currency) return null;
    final total = month * 12;
    if (total <= 0 || total - year < total / 100) return null;
    return _YearlySaving(total, total - year);
  }
}

class _Plan {
  const _Plan({
    required this.id,
    required this.title,
    required this.price,
    required this.period,
    required this.cta,
    this.description,
    this.badge,
  });

  final String id;
  final String title;
  final String price;
  final String period;
  final String cta;

  /// The free trial, when there is one.
  final String? description;
  final String? badge;
}

typedef _Feature = (IconData, String, String);

List<_Feature> _features(L10n l10n) => [
  (
    Symbols.document_scanner_rounded,
    l10n.paywallFeatOcr,
    l10n.paywallFeatOcrSub,
  ),
  (Symbols.auto_awesome_rounded, l10n.paywallFeatAi, l10n.paywallFeatAiSub),
  (
    Symbols.leaderboard_rounded,
    l10n.paywallFeatInsights,
    l10n.paywallFeatInsightsSub,
  ),
  (Symbols.cloud_rounded, l10n.paywallFeatSync, l10n.paywallFeatSyncSub),
  (
    Symbols.all_inclusive_rounded,
    l10n.paywallFeatUnlimited,
    l10n.paywallFeatUnlimitedSub,
  ),
  (Symbols.palette_rounded, l10n.paywallFeatThemes, l10n.paywallFeatThemesSub),
  (Symbols.description_rounded, l10n.paywallFeatPdf, l10n.paywallFeatPdfSub),
  (
    Symbols.headphones_rounded,
    l10n.paywallFeatSupport,
    l10n.paywallFeatSupportSub,
  ),
];

/// The mountains under the promise; the sun comes up once, as it opens.
class _Sky extends StatelessWidget {
  const _Sky({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final top = MediaQuery.paddingOf(context).top;
    final still = MediaQuery.disableAnimationsOf(context);
    return DecoratedBox(
      decoration: alpineSky(c.isDark),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 128,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: still ? 1 : 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, rise, _) =>
                  AlpineRange(night: c.isDark, compact: true, rise: rise),
            ),
          ),
          SunriseContentWidth(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, top + 58, 20, 118),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Symbols.crown_rounded,
                        size: 18,
                        color: c.isDark
                            ? const Color(0xFFE0D6FF)
                            : const Color(0xFF5836B7),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'PREMIUM',
                        style: SunriseType.caption.copyWith(
                          color: c.isDark
                              ? const Color(0xFFE0D6FF)
                              : const Color(0xFF5836B7),
                          fontSize: 11.5,
                          letterSpacing: 1.7,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: SunriseType.heroTitle.copyWith(
                          color: c.ink,
                          fontSize: 26,
                          height: 1.08,
                          letterSpacing: -1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A frosted button on the sky.
class _Haze extends StatelessWidget {
  const _Haze({
    required this.child,
    required this.onTap,
    required this.label,
    this.round = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final String label;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      child: SizedBox(
        height: 48,
        width: round ? 48 : null,
        child: Center(
          widthFactor: 1,
          child: SunriseGlass(
            radius: BorderRadius.circular(28),
            blur: 18,
            color: c.surface.withValues(alpha: .62),
            child: Padding(
              padding: round
                  ? const EdgeInsets.all(8)
                  : const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: IconTheme(
                data: IconThemeData(color: c.ink),
                child: DefaultTextStyle(
                  style: SunriseType.label.copyWith(
                    color: c.ink,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.state});

  final PremiumState state;

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final days = state.daysRemaining;
    final note = state.tier == SubscriptionTier.premiumLifetime
        ? l10n.paywallLifetimeNever
        : days != null
        ? l10n.paywallDaysRemaining(days)
        : l10n.paywallActiveTagline;
    return SunriseCard(
      color: c.tintPeach,
      shadow: false,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          IconTile(
            icon: Symbols.verified_rounded,
            color: c.onFill,
            background: c.accent,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.tier.displayName,
                  style: SunriseType.rowTitle.copyWith(color: c.ink),
                ),
                Text(note, style: SunriseType.caption.copyWith(color: c.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Benefits extends StatelessWidget {
  const _Benefits(this.features, {this.unlocked = false});

  final List<_Feature> features;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Column(
      children: [
        for (final (i, (icon, title, sub)) in features.indexed) ...[
          if (i > 0) const SizedBox(height: 14),
          Row(
            children: [
              IconTile(
                icon: icon,
                color: c.accentText,
                background: c.tintPeach,
                size: 36,
                radius: 12,
                iconSize: 19,
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: SunriseType.rowTitle.copyWith(color: c.ink),
                    ),
                    Text(
                      sub,
                      style: SunriseType.caption.copyWith(
                        color: c.muted,
                        fontSize: 12.8,
                      ),
                    ),
                  ],
                ),
              ),
              if (unlocked)
                Icon(
                  Symbols.check_circle_rounded,
                  fill: 1,
                  size: 20,
                  color: c.positive,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// One plan on one line: radio, name, saving, store price.
class _PlanRow extends StatelessWidget {
  const _PlanRow({
    required this.plan,
    required this.selected,
    required this.onTap,
  });

  final _Plan plan;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Semantics(
      selected: selected,
      button: true,
      child: Pressable(
        onTap: onTap,
        haptic: true,
        scale: .985,
        child: AnimatedContainer(
          duration: SunriseMotion.press,
          constraints: const BoxConstraints(minHeight: 53),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? c.tintPeach : c.surface,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected ? c.accent : c.tabBarBorder,
              width: 2,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          child: Row(
            children: [
              // The dot fills from the rim inwards.
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: c.surface,
                  border: Border.all(
                    color: selected ? c.accent : c.subtle,
                    width: selected ? 5 : 1.5,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Wraps rather than squeezing the name, which a badge and
                    // a long local price did on a 360dp phone.
                    Wrap(
                      spacing: 8,
                      runSpacing: 3,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          plan.title,
                          style: SunriseType.rowTitle.copyWith(
                            color: c.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (plan.badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: c.accent,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              plan.badge!,
                              style: SunriseType.caption.copyWith(
                                color: c.onFill,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (plan.description != null)
                      Text(
                        plan.description!,
                        style: SunriseType.caption.copyWith(color: c.muted),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // A price in some currencies is long ("BDT 7,100.00"); it
              // shrinks to fit before it takes the name's room.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .4,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      text: plan.price,
                      style: SunriseType.rowTitle.copyWith(
                        color: c.ink,
                        fontWeight: FontWeight.w700,
                      ),
                      children: [
                        TextSpan(
                          text: plan.period.startsWith('/')
                              ? plan.period
                              : ' ${plan.period}',
                          style: SunriseType.caption.copyWith(color: c.muted),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A question that opens in place.
class _Question extends StatefulWidget {
  const _Question(this.title, {required this.child});

  final String title;
  final Widget child;

  @override
  State<_Question> createState() => _QuestionState();
}

class _QuestionState extends State<_Question> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: InkWell(
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: SunriseType.rowTitle.copyWith(
                          color: c.ink,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: _open ? .125 : 0,
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutBack,
                      child: Icon(
                        Symbols.add_rounded,
                        size: 20,
                        color: c.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: widget.child,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _LegalLinks extends StatelessWidget {
  const _LegalLinks();

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    Widget link(String title, String asset) => TextButton(
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => LegalDocumentViewer(title: title, assetPath: asset),
        ),
      ),
      child: Text(
        title,
        style: SunriseType.label.copyWith(color: c.muted, fontSize: 12.5),
      ),
    );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        link(l10n.settingsTermsOfService, 'assets/legal/terms.md'),
        Text('·', style: SunriseType.label.copyWith(color: c.muted)),
        link(l10n.settingsPrivacyPolicy, 'assets/legal/privacy.md'),
      ],
    );
  }
}

/// The purchase button and what it commits you to, always on screen.
class _Footer extends StatelessWidget {
  const _Footer({
    required this.plan,
    required this.loading,
    required this.onBuy,
    required this.error,
    required this.onClearError,
  });

  final _Plan plan;
  final bool loading;
  final VoidCallback? onBuy;
  final String? error;
  final VoidCallback onClearError;

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.divider)),
      ),
      child: SafeArea(
        top: false,
        child: SunriseContentWidth(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(17, 12, 17, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Icon(Symbols.error_rounded, color: c.negative),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            error!,
                            style: SunriseType.label.copyWith(color: c.ink),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Symbols.close_rounded,
                            color: c.muted,
                            size: 18,
                          ),
                          onPressed: onClearError,
                        ),
                      ],
                    ),
                  ),
                SunriseButton(
                  label: '${plan.cta} · ${plan.price}',
                  loading: loading,
                  onPressed: onBuy,
                ),
                const SizedBox(height: 8),
                Text(
                  plan.id == PremiumProductIds.lifetime
                      ? l10n.paywallFootLifetime
                      : l10n.paywallFootSubscription,
                  textAlign: TextAlign.center,
                  style: SunriseType.caption.copyWith(color: c.muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
