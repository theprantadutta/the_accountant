import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:the_accountant/features/wallets/screens/wallet_management_screen.dart';
import 'package:the_accountant/features/voice_log/providers/voice_fab_provider.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/core/utils/responsive.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/features/ai_assistant/screens/ai_assistant_screen.dart'
    show AIAssistantScreenGated;
import 'package:the_accountant/features/authentication/providers/auth_provider.dart';
import 'package:the_accountant/features/budgets/screens/budget_detail_screen.dart';
import 'package:the_accountant/shared/widgets/sensitive.dart';
import 'package:the_accountant/features/budgets/screens/budget_list_screen.dart';
import 'package:the_accountant/features/credit_debt/providers/credit_debt_provider.dart';
import 'package:the_accountant/features/credit_debt/screens/credit_debt_screen.dart';
import 'package:the_accountant/features/dashboard/domain/home_layout.dart';
import 'package:the_accountant/features/dashboard/providers/financial_data_provider.dart';
import 'package:the_accountant/features/dashboard/providers/home_layout_provider.dart';
import 'package:the_accountant/features/dashboard/widgets/pinned_goals_section.dart';
import 'package:the_accountant/features/forecast/providers/forecast_provider.dart';
import 'package:the_accountant/features/forecast/widgets/shortfall_home_banner.dart';
import 'package:the_accountant/features/notifications/providers/notification_history_provider.dart';
import 'package:the_accountant/features/notifications/screens/notification_inbox_screen.dart';
import 'package:the_accountant/features/reports/providers/reports_provider.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/subscriptions/providers/subscription_dashboard_provider.dart';
import 'package:the_accountant/features/subscriptions/screens/subscription_dashboard_screen.dart';
import 'package:the_accountant/features/transactions/screens/transaction_list_screen.dart';
import 'package:the_accountant/features/transactions/screens/transaction_type_screen.dart';
import 'package:the_accountant/features/transactions/widgets/sunrise_transaction_row.dart';
import 'package:the_accountant/features/networth/providers/net_worth_provider.dart';
import 'package:the_accountant/features/networth/screens/net_worth_screen.dart';
import 'package:the_accountant/features/voice_log/widgets/voice_log_sheet.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

/// Today: greeting, net worth, earned and spent, and today's activity, then
/// the rest of the user's home sections in the order they chose.
class ResponsiveFinancialOverview extends ConsumerStatefulWidget {
  const ResponsiveFinancialOverview({
    super.key,
    this.balanceKey,
    this.notificationKey,
  });

  /// Marks the net-worth card for the first-run walkthrough.
  final Key? balanceKey;

  /// Marks the bell for the walkthrough.
  final Key? notificationKey;

  @override
  ConsumerState<ResponsiveFinancialOverview> createState() =>
      _ResponsiveFinancialOverviewState();
}

class _ResponsiveFinancialOverviewState
    extends ConsumerState<ResponsiveFinancialOverview>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    duration: const Duration(milliseconds: 700),
    vsync: this,
  )..forward();

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  void _push(Widget screen) {
    HapticFeedback.lightImpact();
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final financialData = ref.watch(financialDataProvider);
    final l10n = L10n.of(context);

    if (financialData.isLoading) {
      return const SunriseTabPage(child: ShimmerDashboard());
    }

    if (financialData.error != null) {
      return SunriseTabPage(
        child: Center(
          child: EmptyState.error(
            title: l10n.dashErrorLoadingFinancialData,
            message: financialData.error,
            retryLabel: l10n.actionRetry,
            onRetry: () =>
                ref.read(financialDataProvider.notifier).refreshData(),
          ),
        ),
      );
    }

    final sections = ref.watch(homeLayoutProvider).visible;
    final income = financialData.monthlyIncome;
    final expenses = financialData.monthlyExpenses;
    final recent = financialData.recentTransactions;
    final c = context.sunrise;

    final blocks = <Widget>[
      _Header(
        showGreeting: sections.contains(HomeSection.greeting),
        bellKey: widget.notificationKey,
        onBell: () => _push(const NotificationInboxScreen()),
      ),
      // Only when a shortfall is close, so it is never a block of its own to
      // arrange: most days there is nothing to say.
      if (ref.watch(homeShortfallProvider) case final forecast?)
        ShortfallHomeBanner(forecast: forecast),
      for (final s in sections)
        if (s != HomeSection.greeting) ?_section(s, income, expenses, recent),
    ];

    final tablet = isTablet(context);

    return SunriseBackground(
      child: SafeArea(
        bottom: false,
        child: SoftEdge(
          child: RefreshIndicator(
            onRefresh: () =>
                ref.read(financialDataProvider.notifier).refreshData(),
            color: c.accent,
            backgroundColor: c.surface,
            edgeOffset: 0,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(
                SunriseSpace.screenX,
                SunriseSpace.screenTop,
                SunriseSpace.screenX,
                SunriseSpace.tabBarClearance,
              ),
              children: [
                SunriseContentWidth(
                  maxWidth: tablet ? 980 : SunriseSpace.maxContentWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < blocks.length; i++)
                        _Staggered(
                          animation: _entrance,
                          index: i,
                          count: blocks.length,
                          child: Padding(
                            padding: EdgeInsets.only(
                              bottom: i == blocks.length - 1
                                  ? 0
                                  : SunriseSpace.section,
                            ),
                            child: blocks[i],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// One home block by name, or null when it has nothing to show.
  Widget? _section(
    HomeSection section,
    double income,
    double expenses,
    List<Transaction> recent,
  ) => switch (section) {
    HomeSection.greeting => null,
    HomeSection.accounts => _NetWorthCard(
      key: widget.balanceKey,
      monthDelta: income - expenses,
      onTap: () => _push(const NetWorthScreen()),
      onWallets: () => _push(const WalletManagementScreen()),
    ),
    HomeSection.quickStats => _quickStats(income, expenses),
    HomeSection.quickLinks => _quickLinks(),
    HomeSection.spendingChart => const _SpendingChartCard(),
    HomeSection.recentTransactions => _todayList(recent),
    HomeSection.budgets => const _BudgetsCard(),
    HomeSection.goals => const PinnedGoalsSection(),
  };

  Widget _quickStats(double income, double expenses) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final currency = ref.watch(defaultCurrencyProvider);
    final decimals = ref.watch(defaultDecimalProvider);
    final nf = ref.watch(numberFormatSettingProvider);
    String fmt(double v) => (v * 100).round().formatCurrency(
      currency,
      useDecimals: decimals,
      numberFormat: nf,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: SunriseStatCard(
                icon: Symbols.south_west_rounded,
                iconColor: c.positive,
                label: l10n.todayEarned,
                value: fmt(income),
                wrapValue: _sensitive,
                onTap: () => _push(
                  const TransactionTypeScreen(transactionType: 'income'),
                ),
              ),
            ),
            const SizedBox(width: SunriseSpace.gap),
            Expanded(
              child: SunriseStatCard(
                icon: Symbols.north_east_rounded,
                iconColor: c.negative,
                label: l10n.todaySpent,
                value: fmt(expenses),
                wrapValue: _sensitive,
                onTap: () => _push(
                  const TransactionTypeScreen(transactionType: 'expense'),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: SunriseSpace.gap),
        _CoachCard(onTap: () => _push(const _AiRoute())),
      ],
    );
  }

  Widget _quickLinks() {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final currency = ref.watch(defaultCurrencyProvider);
    final decimals = ref.watch(defaultDecimalProvider);
    final nf = ref.watch(numberFormatSettingProvider);
    final net = ref.watch(creditDebtProvider).netBalance;
    final subs = ref.watch(subscriptionDashboardProvider).totalMonthlyCost;

    return Row(
      children: [
        Expanded(
          child: SunriseStatCard(
            icon: Symbols.handshake_rounded,
            iconColor: net >= 0 ? c.positive : c.owed,
            label: l10n.dashCreditDebt,
            value: net.formatCurrencyWithSign(
              currency,
              isIncome: net >= 0,
              useDecimals: decimals,
              numberFormat: nf,
            ),
            wrapValue: _sensitive,
            footer: Text(
              net >= 0 ? l10n.todayNetCredit : l10n.todayNetDebt,
              style: SunriseType.caption.copyWith(color: c.subtle),
            ),
            onTap: () => _push(const CreditDebtScreen()),
          ),
        ),
        const SizedBox(width: SunriseSpace.gap),
        Expanded(
          child: SunriseStatCard(
            icon: Symbols.autorenew_rounded,
            iconColor: c.accent,
            label: l10n.dashSubscriptions,
            // Already in cents (the provider normalises minor units).
            value: subs.round().formatCurrency(
              currency,
              useDecimals: decimals,
              numberFormat: nf,
            ),
            wrapValue: _sensitive,
            footer: Text(
              l10n.todayMonthly,
              style: SunriseType.caption.copyWith(color: c.subtle),
            ),
            onTap: () => _push(const SubscriptionDashboardScreen()),
          ),
        ),
      ],
    );
  }

  Widget _todayList(List<Transaction> recent) {
    final l10n = L10n.of(context);
    final now = DateTime.now();
    final today = recent
        .where(
          (t) =>
              t.date.year == now.year &&
              t.date.month == now.month &&
              t.date.day == now.day,
        )
        .toList();
    final showingToday = today.isNotEmpty || recent.isEmpty;
    final rows = (showingToday ? today : recent).take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          showingToday ? l10n.todayTitle : l10n.todayRecent,
          actionLabel: l10n.todayAllActivity,
          onAction: () => _push(const TransactionListScreen(standalone: true)),
        ),
        if (rows.isEmpty)
          SunriseCard(
            child: EmptyState(
              compact: true,
              icon: Symbols.receipt_long_rounded,
              title: l10n.todayNothingYet,
              message: l10n.todayNothingYetBody,
            ),
          )
        else
          ListCard(
            children: [
              for (final t in rows)
                SunriseTransactionRow(transaction: t, showDate: !showingToday),
            ],
          ),
      ],
    );
  }
}

/// The AI assistant, gated, as a pushed screen.
class _AiRoute extends StatelessWidget {
  const _AiRoute();

  @override
  Widget build(BuildContext context) => const AIAssistantScreenGated();
}

/// Entrance: each block fades and rises in turn.
class _Staggered extends StatelessWidget {
  const _Staggered({
    required this.animation,
    required this.index,
    required this.count,
    required this.child,
  });

  final Animation<double> animation;
  final int index;
  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = (index / (count + 2)).clamp(0.0, .7);
    final curve = CurvedAnimation(
      parent: animation,
      curve: Interval(start, (start + .4).clamp(0, 1), curve: Curves.easeOut),
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, .06),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  }
}

/// Date line, bell, and "Good evening, Name".
class _Header extends ConsumerWidget {
  const _Header({
    required this.showGreeting,
    required this.onBell,
    this.bellKey,
  });

  final bool showGreeting;
  final VoidCallback onBell;
  final Key? bellKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final unread = ref.watch(unreadNotificationCountProvider);
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final date = DateFormat('EEE, d MMMM', locale).format(now);

    final fullName = ref.watch(authProvider).displayName?.trim() ?? '';
    final first = fullName.isEmpty ? '' : fullName.split(RegExp(r'\s+')).first;
    final hour = now.hour;
    final greeting = first.isEmpty
        ? (hour < 12
              ? l10n.todayGoodMorningPlain
              : hour < 17
              ? l10n.todayGoodAfternoonPlain
              : l10n.todayGoodEveningPlain)
        : (hour < 12
              ? l10n.todayGoodMorning(first)
              : hour < 17
              ? l10n.todayGoodAfternoon(first)
              : l10n.todayGoodEvening(first));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                date,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: SunriseType.label.copyWith(color: c.muted, fontSize: 14),
              ),
            ),
            // Hide or show every balance and total, for when someone can
            // see the screen.
            PrivacyEyeButton(
              key: const Key('today_privacy_eye'),
              builder: (icon, tooltip, onTap) =>
                  SunriseIconButton(icon: icon, tooltip: tooltip, onTap: onTap),
            ),
            const SizedBox(width: 10),
            // Say a transaction instead of typing it. The floating button is
            // the same thing, so only one of them shows.
            if (!ref.watch(voiceFabProvider.select((f) => f.enabled))) ...[
              VoiceLogButton(onTap: () => startVoiceLog(context, ref)),
              const SizedBox(width: 10),
            ],
            KeyedSubtree(
              key: bellKey,
              child: SunriseIconButton(
                icon: Symbols.notifications_rounded,
                tooltip: l10n.todayNotifications,
                onTap: onBell,
                badge: unread == 0
                    ? null
                    : Container(
                        constraints: const BoxConstraints(minWidth: 18),
                        height: 18,
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: c.negative,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: c.base, width: 1.5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          unread > 99 ? '99+' : '$unread',
                          style: SunriseType.tabLabel.copyWith(
                            color: c.onNegative,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
        if (showGreeting) ...[
          const SizedBox(height: 10),
          Semantics(
            header: true,
            child: Text(
              greeting,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: SunriseType.greeting.copyWith(color: c.ink),
            ),
          ),
        ],
      ],
    );
  }
}

/// The net-worth hero: the figure over the theme's mountains, and how this
/// month has moved it.
class _NetWorthCard extends ConsumerWidget {
  const _NetWorthCard({
    super.key,
    required this.monthDelta,
    required this.onWallets,
    this.onTap,
  });

  /// This month's income minus expenses, in major units.
  final double monthDelta;
  final VoidCallback onWallets;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final currency = ref.watch(defaultCurrencyProvider);
    final decimals = ref.watch(defaultDecimalProvider);
    final nf = ref.watch(numberFormatSettingProvider);
    // What the user is worth, from the same summary as the net worth screen
    // the card opens, so the two always show one figure. It used to be the
    // account balances alone, which made lending money read as losing it and
    // borrowing as gaining it; see NetWorthService for the definition.
    final total = ref.watch(netWorthProvider).asData?.value.total ?? 0;

    final deltaCents = (monthDelta * 100).round();
    final deltaText = deltaCents.formatCurrencyWithSign(
      currency,
      isIncome: deltaCents >= 0,
      useDecimals: false,
      numberFormat: nf,
    );

    return GradientCard(
      onTap: onTap,
      height: 172,
      padding: const EdgeInsets.fromLTRB(19, 17, 19, 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.todayNetWorth,
                style: SunriseType.label.copyWith(
                  color: c.onHero,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Symbols.chevron_right_rounded,
                size: 18,
                color: c.onHero.withValues(alpha: .7),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Sensitive(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                '$signMark${total < 0 ? '−' : ''}${total.abs().formatCurrency(currency, useDecimals: decimals && total.abs() < 10000000, numberFormat: nf)}',
                maxLines: 1,
                style: SunriseType.balance.copyWith(color: c.onHero),
              ),
            ),
          ),
          const SizedBox(height: 1),
          Row(
            children: [
              Flexible(
                child: Sensitive(
                  child: HeroTag(
                    icon: deltaCents >= 0
                        ? Symbols.trending_up_rounded
                        : Symbols.trending_down_rounded,
                    label: l10n.todayThisMonthDelta(
                      deltaText.replaceFirst('-', '−'),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Straight to the accounts behind the figure. The padding is
              // part of the target, so the pill is easy to hit.
              Pressable(
                key: const Key('today_wallets'),
                onTap: onWallets,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: HeroTag(
                    icon: Symbols.account_balance_wallet_rounded,
                    label: l10n.walletsTitle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The entry to the AI assistant on Today.
class _CoachCard extends StatelessWidget {
  const _CoachCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    return SunriseCard(
      onTap: onTap,
      color: c.tintOrange,
      border: Border.all(
        color: c.isDark ? const Color(0x45A599FF) : c.tintPeach,
      ),
      shadow: false,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: c.gradient,
              borderRadius: BorderRadius.circular(SunriseRadius.iconTile),
              boxShadow: c.selectedShadow,
            ),
            child: Icon(
              Symbols.auto_awesome_rounded,
              color: c.onFill,
              fill: 1,
              size: 21,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.todayCoachTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: SunriseType.rowTitle.copyWith(
                    color: c.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.todayCoachBody,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: SunriseType.caption.copyWith(color: c.muted),
                ),
              ],
            ),
          ),
          Icon(Symbols.chevron_right_rounded, color: c.ink, size: 21),
        ],
      ),
    );
  }
}

/// The spending line for the current period, softly filled.
class _SpendingChartCard extends ConsumerWidget {
  const _SpendingChartCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final reports = ref.watch(reportsProvider);
    final spots = reports.toLineChartSpots();
    final maxY = reports.getMaxY();

    return SunriseCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.dashSpendingOverview,
            style: SunriseType.section.copyWith(color: c.ink, fontSize: 16),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 160,
            child: spots.isEmpty
                ? Center(
                    child: Text(
                      l10n.dashNoSpendingDataYet,
                      style: SunriseType.label.copyWith(color: c.subtle),
                    ),
                  )
                : LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: maxY > 0 ? maxY / 4 : 1,
                        getDrawingHorizontalLine: (_) =>
                            FlLine(color: c.divider, strokeWidth: 1),
                      ),
                      titlesData: const FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineTouchData: const LineTouchData(enabled: false),
                      minY: 0,
                      maxY: maxY,
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          preventCurveOverShooting: true,
                          gradient: c.gradientShort,
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, _, _, index) =>
                                FlDotCirclePainter(
                                  radius: index == spots.length - 1 ? 4.5 : 0,
                                  color: c.gradientEnd,
                                  // Or the hidden ones cut gaps in the line.
                                  strokeWidth: index == spots.length - 1
                                      ? 2.5
                                      : 0,
                                  strokeColor: c.surface,
                                ),
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                c.gradientMid.withValues(alpha: .25),
                                c.gradientMid.withValues(alpha: 0),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    duration: SunriseMotion.chart,
                  ),
          ),
        ],
      ),
    );
  }
}

/// Active budgets with progress bars.
class _BudgetsCard extends ConsumerWidget {
  const _BudgetsCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final items = ref.watch(budgetProgressDetailsProvider);
    final currency = ref.watch(defaultCurrencyProvider);
    final nf = ref.watch(numberFormatSettingProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          l10n.dashBudgetProgress,
          actionLabel: l10n.dashManage,
          onAction: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const BudgetListScreen())),
        ),
        SunriseCard(
          child: items.isEmpty
              ? Text(
                  l10n.reportNoActiveBudgets,
                  style: SunriseType.label.copyWith(color: c.subtle),
                )
              : Column(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) const SizedBox(height: 16),
                      _BudgetBar(
                        key: ValueKey('today_budget_${items[i].budgetId}'),
                        budgetId: items[i].budgetId,
                        name: items[i].budgetName,
                        spent: items[i].spent,
                        limit: items[i].limit,
                        caption: (int spent, int limit) =>
                            '${spent.formatCurrency(currency, useDecimals: false, numberFormat: nf)} / '
                            '${limit.formatCurrency(currency, useDecimals: false, numberFormat: nf)}',
                        withinLabel: l10n.todayWithinBudget,
                        overLabel: l10n.todayOverBudget,
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _BudgetBar extends StatelessWidget {
  const _BudgetBar({
    super.key,
    required this.budgetId,
    required this.name,
    required this.spent,
    required this.limit,
    required this.caption,
    required this.withinLabel,
    required this.overLabel,
  });

  final String budgetId;
  final String name;
  final int spent;
  final int limit;
  final String Function(int spent, int limit) caption;
  final String withinLabel;
  final String overLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final pct = limit <= 0 ? 0.0 : spent / limit;
    final over = pct > 1;
    // The row opens its budget. It looked like it would, and only Manage,
    // then the budget again, got there.
    return Pressable(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => BudgetDetailScreen(budgetId: budgetId),
        ),
      ),
      semanticLabel: name,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: SunriseType.rowTitle.copyWith(color: c.ink),
                ),
              ),
              // Shrinks rather than overflows when large sums meet a narrow
              // phone or large text.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .5,
                ),
                child: Sensitive(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      caption(spent, limit),
                      maxLines: 1,
                      style: SunriseType.label.copyWith(
                        color: c.subtle,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Stack(
              children: [
                Container(height: 8, color: c.toggleOff),
                FractionallySizedBox(
                  widthFactor: pct.clamp(0.0, 1.0),
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: over ? c.negative : null,
                      gradient: over ? null : c.gradientShort,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  over ? overLabel : withinLabel,
                  style: SunriseType.caption.copyWith(
                    color: over ? c.negative : c.subtle,
                  ),
                ),
              ),
              Text(
                '${(pct * 100).clamp(0, 999).toStringAsFixed(0)}%',
                style: SunriseType.caption.copyWith(
                  color: c.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Hides a balance or total while amounts are hidden.
Widget _sensitive(Widget value) => Sensitive(child: value);
