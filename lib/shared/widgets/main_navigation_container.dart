import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/providers/connectivity_provider.dart';
import 'package:the_accountant/features/authentication/presentation/widgets/auth_wrapper.dart';
import 'package:the_accountant/features/cards/screens/card_bills_screen.dart';
import 'package:the_accountant/features/forecast/screens/cash_flow_forecast_screen.dart';
import 'package:the_accountant/features/plans/screens/plan_detail_screen.dart';
import 'package:the_accountant/features/plans/screens/plans_screen.dart';
import 'package:the_accountant/features/notifications/screens/notification_inbox_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:the_accountant/core/domain/app_destination.dart';
import 'package:the_accountant/core/providers/deep_link_provider.dart';
import 'package:the_accountant/core/providers/default_wallet_provider.dart';
import 'package:the_accountant/core/providers/startup_flow_provider.dart';
import 'package:the_accountant/core/providers/sync_provider.dart';
import 'package:the_accountant/core/providers/walkthrough_provider.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:the_accountant/core/services/deep_link_service.dart';
import 'package:the_accountant/core/services/notification_service.dart';
import 'package:the_accountant/core/utils/responsive.dart';
import 'package:the_accountant/features/ai/screens/receipt_scanner_screen.dart';
import 'package:the_accountant/features/budgets/screens/budget_list_screen.dart';
import 'package:the_accountant/features/dashboard/widgets/responsive_financial_overview.dart';
import 'package:the_accountant/features/notifications/providers/notification_history_provider.dart';
import 'package:the_accountant/features/notifications/widgets/notification_permission_primer.dart';
import 'package:the_accountant/features/reports/screens/reports_screen.dart';
import 'package:the_accountant/features/settings/screens/settings_screen.dart';
import 'package:the_accountant/features/settings/widgets/privacy_sheets.dart';
import 'package:the_accountant/features/startup/screens/startup_recovery_screen.dart';
import 'package:the_accountant/features/transactions/screens/add_transaction_screen.dart';
import 'package:the_accountant/features/transactions/screens/transaction_detail_screen.dart';
import 'package:the_accountant/features/transactions/screens/transaction_list_screen.dart';
import 'package:the_accountant/features/transactions/widgets/transaction_type_header.dart';
import 'package:the_accountant/features/voice_log/providers/voice_fab_provider.dart';
import 'package:the_accountant/features/voice_log/widgets/voice_fab.dart';
import 'package:the_accountant/features/walkthrough/walkthrough_service.dart';
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart';
import 'package:the_accountant/features/wallets/screens/create_first_wallet_screen.dart';
import 'package:the_accountant/features/zakat/screens/zakat_screen.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/features/encryption/widgets/encryption_intro.dart';

/// The signed-in shell: Today, Transactions, Add, Stats and More.
///
/// The AI assistant used to be a tab; it is reached from cards on Today and
/// Stats and from More.
class MainNavigationContainer extends ConsumerStatefulWidget {
  const MainNavigationContainer({super.key});

  @override
  ConsumerState<MainNavigationContainer> createState() =>
      _MainNavigationContainerState();
}

class _MainNavigationContainerState
    extends ConsumerState<MainNavigationContainer>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  /// Whether the offline toast has been shown in this run of the app.
  static bool _toldOffline = false;

  // Walkthrough targets.
  final GlobalKey _balanceKey = GlobalKey();
  final GlobalKey _addKey = GlobalKey();
  final GlobalKey _navTransactionsKey = GlobalKey();
  final GlobalKey _navStatsKey = GlobalKey();
  final GlobalKey _navMoreKey = GlobalKey();

  /// Crossfade plus a 6dp rise on every tab switch.
  late final AnimationController _tabFade = AnimationController(
    vsync: this,
    duration: SunriseMotion.tab,
    value: 1,
  );

  late final List<Widget> _screens = [
    ResponsiveFinancialOverview(balanceKey: _balanceKey),
    // Transactions rather than wallets: what was spent, month by month, is
    // what people come back to every day. Wallets are under Net worth and More.
    const TransactionListScreen(),
    const ReportsScreen(),
    const SettingsScreen(),
  ];

  /// One per tab, picked up by its page's own list.
  late final List<ScrollController> _tabScrolls = [
    for (final _ in _screens) ScrollController(),
  ];

  /// Stable English names, for analytics. Event identifiers, not labels.
  static const List<String> _screenTitles = [
    'Dashboard',
    'Transactions',
    'Reports',
    'Settings',
  ];

  /// The tab each destination lives on, for the ones that are tabs.
  static const Map<AppDestination, int> _tabFor = {
    AppDestination.dashboard: 0,
    AppDestination.transactions: 1,
    AppDestination.reports: 2,
    AppDestination.settings: 3,
  };

  /// Act on a link that has been waiting for somewhere safe to go.
  ///
  /// This runs only from the main shell, which the auth wrapper reaches only
  /// once the account is signed in, its store is bound and the startup flow has
  /// settled. That is the enforcement of the rule that a link may name a place
  /// but never get past the sign-in wall to it.
  void _followPendingLink() {
    final service = ref.read(deepLinkServiceProvider);
    final link = service.take();
    if (link == null || !mounted) return;

    final tab = _tabFor[link.destination];
    if (tab != null) {
      _select(tab);
      return;
    }

    final screen = switch (link.destination) {
      AppDestination.addExpense => const AddTransactionScreen(),
      AppDestination.addIncome => const AddTransactionScreen(
        initialType: TransactionTypeSelection.income,
      ),
      AppDestination.addTransfer => const AddTransactionScreen(
        initialType: TransactionTypeSelection.transfer,
      ),
      AppDestination.budgets => const BudgetListScreen(),
      // Gated by the screen itself, so a link cannot buy anybody premium.
      AppDestination.scanReceipt => const ReceiptScannerScreenGated(),
      AppDestination.transactionDetail =>
        link.entityId == null
            ? null
            : TransactionDetailScreen(transactionId: link.entityId!),
      AppDestination.notifications => const NotificationInboxScreen(),
      AppDestination.plans =>
        link.entityId == null
            ? const PlansScreen()
            : PlanDetailScreen(planId: link.entityId!),
      AppDestination.cardBills => CardBillsScreen(focusWalletId: link.entityId),
      AppDestination.forecast => const CashFlowForecastScreen(),
      AppDestination.zakat => const ZakatScreen(),
      _ => null,
    };
    if (screen == null) return;

    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationHistoryProvider.notifier).loadUnreadCount();
      // The opening tab, which no tap reports: without it a session began
      // on the loading screen and never reached the dashboard in Analytics.
      AnalyticsService().logScreenView(
        screenName: _screenTitles[_currentIndex],
      );

      // No arbitrary delay: the service waits for the widgets it points at to
      // exist.
      final walkthroughState = ref.read(walkthroughProvider);
      if (!walkthroughState.hasSeenWalkthrough && mounted) _startWalkthrough();

      // Ask about notifications with an in-app priming prompt (never the bare
      // iOS dialog on launch), then about the floating mic.
      _afterWalkthrough();

      // A link that arrived before there was anywhere safe to send it — a cold
      // start from a launcher shortcut is exactly that — has been waiting.
      final links = ref.read(deepLinkServiceProvider);
      _deepLinks = links;
      links.pending.addListener(_followPendingLink);
      _followPendingLink();

      // Registered from here rather than from the app widget, which sits above
      // the MaterialApp and so cannot read the localisations these labels need.
      final l10n = L10n.of(context);
      links.registerShortcuts([
        ShortcutItem(
          type: DeepLinkParser.shortcutAddExpense,
          localizedTitle: l10n.shortcutAddExpense,
          icon: 'ic_shortcut_expense',
        ),
        ShortcutItem(
          type: DeepLinkParser.shortcutAddIncome,
          localizedTitle: l10n.shortcutAddIncome,
          icon: 'ic_shortcut_income',
        ),
        ShortcutItem(
          type: DeepLinkParser.shortcutScanReceipt,
          localizedTitle: l10n.shortcutScanReceipt,
          icon: 'ic_shortcut_scan',
        ),
        ShortcutItem(
          type: DeepLinkParser.shortcutTransactions,
          localizedTitle: l10n.shortcutTransactions,
          icon: 'ic_shortcut_list',
        ),
      ]);
    });
  }

  /// The service this widget's pending-link listener is attached to.
  ///
  /// Held rather than looked up again in [dispose], where `ref` cannot be used:
  /// Riverpod throws a plain `StateError` there, in release as well as debug,
  /// so tearing this shell down — signing out is the ordinary way — crashed the
  /// app outright rather than merely warning.
  DeepLinkService? _deepLinks;

  @override
  void dispose() {
    _deepLinks?.pending.removeListener(_followPendingLink);
    _tabFade.dispose();
    for (final scroll in _tabScrolls) {
      scroll.dispose();
    }
    super.dispose();
  }

  /// Shows the notification priming prompt on the home screen — once, and only
  /// after the first-run walkthrough is done so the two don't overlap.
  Future<void> _maybeShowNotificationPrimer() async {
    const primerShownKey = 'notification_primer_shown';
    final prefs = ref.read(sharedPreferencesProvider);
    if (prefs.getBool(primerShownKey) ?? false) return;

    if (!ref.read(walkthroughProvider).hasSeenWalkthrough) return;

    if (await NotificationService().hasPermission()) {
      await prefs.setBool(primerShownKey, true);
      return;
    }

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;

    await showNotificationPermissionPrimer(context);
    await prefs.setBool(primerShownKey, true);
  }

  /// The one-time questions, in turn, once the tour is out of the way.
  Future<void> _afterWalkthrough() async {
    await _maybeShowNotificationPrimer();
    await _maybeAskAboutVoiceFab();
    await _maybeShowEncryptionIntro();
    await _maybeShowPrivacyIntro();
  }

  /// Says once, from 5.0, that data is now encrypted and offers the optional
  /// passphrase. Same rules as the other one-time notes: never over another
  /// question, another tab or a pushed screen, and one per open.
  Future<void> _maybeShowEncryptionIntro() async {
    if (_askedThisSession) return;
    if (!ref.read(walkthroughProvider).hasSeenWalkthrough) return;
    final fab = ref.read(voiceFabProvider);
    if (!fab.loaded || !fab.asked) return;
    if (!mounted || _currentIndex != 0) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(EncryptionIntro.seenKey) ?? false) return;
    _askedThisSession = true;
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    await EncryptionIntro.maybeShow(context, ref);
  }

  /// Whether a one-time question was put this session, so a second one waits
  /// for the next open rather than stacking on top of it.
  bool _askedThisSession = false;

  /// Says once that balances can now be hidden. Not over another question,
  /// another tab or a pushed screen.
  Future<void> _maybeShowPrivacyIntro() async {
    if (_askedThisSession) return;
    if (!ref.read(walkthroughProvider).hasSeenWalkthrough) return;
    final fab = ref.read(voiceFabProvider);
    if (!fab.loaded || !fab.asked) return;
    if (!mounted || _currentIndex != 0) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    _askedThisSession = true;
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    await PrivacyIntro.maybeShow(context, ref);
  }

  /// Asks, once, whether to float a mic over Today. Not during the tour, and
  /// not over another tab or a pushed screen.
  bool _askingAboutVoiceFab = false;

  Future<void> _maybeAskAboutVoiceFab() async {
    if (_askingAboutVoiceFab) return;
    if (!ref.read(walkthroughProvider).hasSeenWalkthrough) return;
    final fab = ref.read(voiceFabProvider);
    if (!fab.loaded || fab.asked) return;
    if (!mounted || _currentIndex != 0) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    _askingAboutVoiceFab = true;
    try {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      _askedThisSession = true;
      await askAboutVoiceFab(context, ref);
    } finally {
      _askingAboutVoiceFab = false;
    }
  }

  // The startup flow is driven by `AuthWrapper`, which decides whether this
  // container is on screen at all. Driving it from here as well was a loop.

  void _startWalkthrough() {
    WalkthroughService.showDashboardWalkthrough(context, ref, {
      'balance': _balanceKey,
      'add': _addKey,
      'navTransactions': _navTransactionsKey,
      'navStats': _navStatsKey,
      'navMore': _navMoreKey,
    });
  }

  /// A returning account with nothing local yet: the same animated intro the
  /// app opens with, so the wait for the cloud copy reads as one launch.
  Widget _buildRestoringScreen() {
    final l10n = L10n.of(context);
    return AuthLoadingScreen(
      key: const ValueKey('restoring'),
      steps: [l10n.sharedWelcomeBack, l10n.sharedRestoringYourDataFromThe],
    );
  }

  void _select(int index) {
    if (index == _currentIndex) {
      _scrollToTop(index);
      return;
    }
    setState(() => _currentIndex = index);
    _tabFade.forward(from: 0);
    AnalyticsService().logScreenView(screenName: _screenTitles[index]);
  }

  /// Choosing the tab already shown takes it back to its top.
  void _scrollToTop(int index) {
    final still = MediaQuery.disableAnimationsOf(context);
    for (final position in _tabScrolls[index].positions) {
      if (position.pixels <= 0) continue;
      if (still) {
        position.jumpTo(0);
      } else {
        position.animateTo(
          0,
          duration: const Duration(milliseconds: 420),
          curve: SunriseMotion.emphasized,
        );
      }
    }
  }

  void _openAdd() {
    HapticFeedback.mediumImpact();
    showAddTransactionScreen(context);
  }

  /// Holding Add: straight to the kind of entry wanted.
  List<SunriseAddAction> _addActions(L10n l10n) => [
    SunriseAddAction(
      icon: Symbols.north_east_rounded,
      label: l10n.shortcutAddExpense,
      onTap: _openAdd,
    ),
    SunriseAddAction(
      icon: Symbols.south_west_rounded,
      label: l10n.shortcutAddIncome,
      onTap: () => showAddTransactionScreen(
        context,
        initialType: TransactionTypeSelection.income,
      ),
    ),
    SunriseAddAction(
      icon: Symbols.document_scanner_rounded,
      label: l10n.shortcutScanReceipt,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ReceiptScannerScreenGated()),
      ),
    ),
  ];

  List<SunriseTabItem> _tabs(L10n l10n) {
    final unread = ref.watch(unreadNotificationCountProvider);
    return [
      SunriseTabItem(
        icon: Symbols.sunny_rounded,
        label: l10n.navToday,
        motion: SunriseTabMotion.turn,
        badge: unread > 0 && _currentIndex != 0,
      ),
      SunriseTabItem(
        icon: Symbols.receipt_long_rounded,
        label: l10n.navTransactions,
        motion: SunriseTabMotion.hop,
        key: _navTransactionsKey,
      ),
      SunriseTabItem(
        icon: Symbols.leaderboard_rounded,
        label: l10n.navStats,
        motion: SunriseTabMotion.grow,
        key: _navStatsKey,
      ),
      SunriseTabItem(
        icon: Symbols.more_horiz_rounded,
        label: l10n.navMore,
        motion: SunriseTabMotion.spread,
        key: _navMoreKey,
      ),
    ];
  }

  Widget _tabBody(Widget content) {
    return AnimatedBuilder(
      animation: _tabFade,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_tabFade.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 6),
            child: child,
          ),
        );
      },
      child: content,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Replay from More: go back to Today and run the tour here, in place.
    // Rebuilding the route stack for it dropped the auth gate underneath, so
    // signing out afterwards had nowhere to go.
    ref.listen(walkthroughProvider, (previous, next) {
      if ((previous?.hasSeenWalkthrough ?? false) && !next.hasSeenWalkthrough) {
        Navigator.of(context).popUntil((route) => route.isFirst);
        _select(0);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _startWalkthrough();
        });
      }
      // A first run: ask the one-time questions once the tour is done, not
      // on the next launch.
      if (!(previous?.hasSeenWalkthrough ?? true) && next.hasSeenWalkthrough) {
        _afterWalkthrough();
      }
    });
    // The saved answer is read after the first frame; ask once it is known.
    ref.listen<VoiceFabState>(voiceFabProvider, (previous, next) {
      if (!(previous?.loaded ?? false) && next.loaded) _maybeAskAboutVoiceFab();
    });
    // Going offline is said once, in a toast, and then never again this run
    // of the app: no banner, no repeats. Everything keeps working offline;
    // the toast only says so.
    ref.listen<bool>(isOnlineProvider, (previous, next) {
      if (next || _toldOffline) return;
      _toldOffline = true;
      showSunriseSnack(
        context,
        L10n.of(context).offlineToast,
        tone: SnackTone.info,
        duration: const Duration(seconds: 5),
      );
    });
    // Background syncs run silently. The one thing worth interrupting for is a
    // sync that failed, and [SyncNotifier] raises that once per run of
    // failures, never for being offline. Manual syncs report on their own
    // screen.
    ref.listen<int>(syncFailureNoticeProvider, (previous, next) {
      if (next > (previous ?? 0)) {
        final specific = ref.read(syncFailureNoticeProvider.notifier).message;
        showSunriseSnack(
          context,
          specific ?? L10n.of(context).syncBackgroundFailed,
          duration: Duration(seconds: specific == null ? 4 : 8),
        );
      }
    });
    final l10n = L10n.of(context);
    final hasWallets = ref.watch(hasWalletsProvider);
    final isLoadingWallets = ref.watch(walletsLoadingProvider);

    // While wallets are being fetched, render the skeleton inside the SAME
    // chrome as the loaded state, so the tab bar persists across the
    // transition and the body simply fills in.
    if (isLoadingWallets) {
      return _chrome(
        l10n,
        const SunriseBackground(
          child: SafeArea(bottom: false, child: ShimmerDashboard()),
        ),
      );
    }

    // No wallets locally. Before assuming this is a brand-new user, wait for the
    // one-time restore sync to finish.
    if (!hasWallets) {
      final flow = ref.watch(startupFlowProvider);

      if (flow.needsUserAttention && !flow.startedOfflineByChoice) {
        return const StartupRecoveryScreen();
      }

      if (!flow.mayOfferFirstWallet) {
        return _buildRestoringScreen();
      }

      return CreateFirstWalletScreen(
        onWalletCreated: () => ref.invalidate(walletProvider),
      );
    }

    final showFab = ref.watch(voiceFabProvider.select((f) => f.enabled));
    return _chrome(
      l10n,
      Stack(
        children: [
          Positioned.fill(
            child: _tabBody(
              IndexedStack(
                index: _currentIndex,
                children: [
                  for (final (i, screen) in _screens.indexed)
                    PrimaryScrollController(
                      controller: _tabScrolls[i],
                      child: screen,
                    ),
                ],
              ),
            ),
          ),
          if (showFab)
            Positioned.fill(child: VoiceFab(visible: _currentIndex == 0)),
        ],
      ),
    );
  }

  /// The shell around a body: tab bar on phones, a rail on tablets.
  Widget _chrome(L10n l10n, Widget body) {
    if (isTablet(context)) {
      final c = context.sunrise;
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Row(
          children: [
            // No frosted layer: the rail has nothing scrolling under it to
            // blur, and the blur hid its icons and labels on some tablets.
            // The page's own wash shows through, status bar included.
            DecoratedBox(
              decoration: BoxDecoration(
                border: BorderDirectional(
                  end: BorderSide(color: c.tabBarBorder),
                ),
              ),
              child: SafeArea(right: false, child: _buildNavRail(l10n)),
            ),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      // The frosted bar floats over content; scrollables pad themselves by
      // SunriseSpace.tabBarClearance so nothing ends up hidden behind it.
      extendBody: true,
      body: body,
      bottomNavigationBar: SunriseTabBar(
        items: _tabs(l10n),
        currentIndex: _currentIndex,
        onTap: _select,
        onAdd: _openAdd,
        addLabel: l10n.navAdd,
        addActions: _addActions(l10n),
        addKey: _addKey,
      ),
    );
  }

  /// Side navigation for tablets: the same four destinations, Add on top.
  Widget _buildNavRail(L10n l10n) {
    final c = context.sunrise;
    final tabs = _tabs(l10n);
    return NavigationRail(
      backgroundColor: Colors.transparent,
      selectedIndex: _currentIndex,
      onDestinationSelected: (i) {
        HapticFeedback.selectionClick();
        _select(i);
      },
      labelType: NavigationRailLabelType.all,
      groupAlignment: -0.7,
      leading: Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 20),
        child: Pressable(
          key: _addKey,
          onTap: _openAdd,
          haptic: true,
          semanticLabel: l10n.navAdd,
          child: Container(
            width: 52,
            height: 40,
            decoration: BoxDecoration(
              gradient: c.gradient,
              borderRadius: BorderRadius.circular(12),
              boxShadow: c.selectedShadow,
            ),
            child: Icon(Symbols.add_rounded, color: context.sunrise.onFill),
          ),
        ),
      ),
      destinations: [
        for (final t in tabs)
          NavigationRailDestination(
            icon: Icon(t.icon, key: t.key, size: 26),
            selectedIcon: Icon(t.icon, size: 26, fill: 1),
            label: Text(t.label),
          ),
      ],
    );
  }
}
