import 'dart:async';
import 'dart:math' as math;
import 'package:the_accountant/core/providers/theme_provider.dart';
import 'package:the_accountant/core/services/native_splash.dart';
import 'package:flutter/services.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/features/authentication/providers/auth_provider.dart';
import 'package:the_accountant/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:the_accountant/features/authentication/presentation/screens/account_linking_screen.dart';
import 'package:the_accountant/features/onboarding/providers/onboarding_provider.dart';
import 'package:the_accountant/features/onboarding/screens/post_signup_onboarding_screen.dart';
import 'package:the_accountant/shared/widgets/main_navigation_container.dart';
import 'package:the_accountant/core/services/subscription_expiry_checker.dart';
import 'package:the_accountant/features/budgets/providers/budget_notification_provider.dart';
import 'package:the_accountant/core/services/secure_token_storage.dart';
import 'package:the_accountant/core/services/api_service.dart';
import 'package:the_accountant/core/services/notification_service.dart';
import 'package:the_accountant/core/providers/data_reload.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/features/forecast/services/shortfall_alerts.dart';
import 'package:the_accountant/features/plans/services/plan_service.dart';
import 'package:the_accountant/features/zakat/services/zakat_reminder.dart';
import 'package:the_accountant/features/notifications/services/local_notification_log.dart';
import 'package:the_accountant/features/premium/providers/premium_provider.dart';
import 'package:the_accountant/features/ai_assistant/providers/ai_chat_provider.dart';
import 'package:the_accountant/features/ai_assistant/providers/ai_quota_provider.dart';
import 'package:the_accountant/features/notifications/providers/notification_history_provider.dart';
import 'package:the_accountant/features/settings/providers/notification_preferences_provider.dart';
import 'package:the_accountant/data/models/premium_features.dart';
import 'package:the_accountant/core/providers/sync_provider.dart';
import 'package:the_accountant/core/providers/intro_legal_provider.dart';
import 'package:the_accountant/features/onboarding/onboarding_screen.dart';
import 'package:the_accountant/features/legal/legal_acceptance_screen.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/settings/screens/lock_screen.dart';
import 'package:the_accountant/core/providers/account_store_provider.dart';
import 'package:the_accountant/core/providers/startup_flow_provider.dart';
import 'package:the_accountant/features/dashboard/providers/financial_data_provider.dart';
import 'package:the_accountant/features/startup/screens/startup_recovery_screen.dart';

class AuthWrapper extends ConsumerStatefulWidget {
  const AuthWrapper({super.key});

  @override
  ConsumerState<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends ConsumerState<AuthWrapper>
    with WidgetsBindingObserver {
  bool _hasCheckedOnboarding = false;
  bool _hasRunStartupChecks = false;
  bool _hasStartedFlow = false;
  bool _isLocked = false;
  DateTime? _pausedAt;

  /// How long the account store may take to be bound before the wait is
  /// treated as a failure rather than a delay.
  ///
  /// The coordinator swaps local files and asks nothing of the network, so
  /// this settles in a frame or two in practice. Nothing retries it, though,
  /// so when it does not settle the gate below used to return a loading
  /// screen on every rebuild for ever - the same never-resolving spinner the
  /// startup flow was rewritten to abolish.
  static const Duration _storeBindLimit = Duration(seconds: 15);
  DateTime? _storeWaitSince;
  Timer? _storeWaitTimer;

  /// How long an unresolved startup keeps the loading screen before saying so.
  ///
  /// Most of what lands on the recovery screen is answered moments later: a
  /// plan restored from the store arriving just after the server said "free",
  /// a reconnect. Flashing a problem at someone for the second it takes to
  /// resolve only frightens them.
  static const _recoveryHold = Duration(seconds: 2);
  Timer? _recoveryTimer;
  bool _recoveryDue = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Sync premium status when auth state has premium info
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncPremiumStatus();
    });
  }

  /// Sync premium status from auth state to premium provider
  void _syncPremiumStatus() {
    final authState = ref.read(authProvider);
    if (authState.isAuthenticated && authState.subscriptionTier != 'free') {
      final tier = SubscriptionTier.fromString(authState.subscriptionTier);
      ref.read(premiumProvider.notifier).updateSubscription(tier: tier);
      debugPrint(
        'AuthWrapper: Synced premium status - tier: ${tier.displayName}',
      );
    }
  }

  @override
  void dispose() {
    _recoveryTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _storeWaitTimer?.cancel();
    super.dispose();
  }

  /// Whether the recovery screen may show yet, starting the wait if not.
  bool _recoveryMayShow() {
    _recoveryTimer ??= Timer(_recoveryHold, () {
      if (mounted) setState(() => _recoveryDue = true);
    });
    return _recoveryDue;
  }

  /// Forgets the wait. Once the screen has been shown, a retry that fails again
  /// goes straight back to it, unless the question has since been answered.
  void _clearRecovery({required bool answered}) {
    if (_recoveryDue && !answered) return;
    _recoveryTimer?.cancel();
    _recoveryTimer = null;
    _recoveryDue = false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // Check biometric lock on resume
      _checkBiometricLockOnResume();
      // When app returns to foreground, check if token needs refresh
      _checkAndRefreshTokenOnResume();
      // Catch up, and restart the periodic sync the pause stopped. It used to
      // be stopped here for good: one trip to the background and the app never
      // synced on its own again until it was restarted.
      ref.read(syncNotifierProvider.notifier).onAppResumed();
      if (ref.read(authProvider).isAuthenticated) {
        _collectPlans().then((_) => _warnOfShortfall());
        _remindZakat();
      }
    } else if (state == AppLifecycleState.paused) {
      _pausedAt = DateTime.now();
      // Stop the periodic timer while in the background, and send any edit
      // still waiting for its sync before the OS suspends the app.
      ref.read(syncNotifierProvider.notifier).onAppPaused();
    }
  }

  /// Check if the app should be locked based on biometric settings and timeout
  void _checkBiometricLockOnResume() {
    final settings = ref.read(settingsProvider);
    if (!settings.biometricLockEnabled) return;

    final timeout = settings.autoLockTimeoutMinutes;

    // -1 means "Never"
    if (timeout == -1) return;

    // 0 means "Immediately" — always lock
    if (timeout == 0) {
      setState(() => _isLocked = true);
      return;
    }

    // Check if enough time has elapsed
    if (_pausedAt != null) {
      final elapsed = DateTime.now().difference(_pausedAt!).inMinutes;
      if (elapsed >= timeout) {
        setState(() => _isLocked = true);
      }
    }
  }

  /// Check and refresh token when app resumes from background
  Future<void> _checkAndRefreshTokenOnResume() async {
    debugPrint('AuthWrapper: App resumed - checking token status');

    // Only check if user is authenticated
    final authState = ref.read(authProvider);
    if (!authState.isAuthenticated) return;

    // Check if token is expiring soon
    final isExpiringSoon = await SecureTokenStorage.isTokenExpiringSoon();
    if (isExpiringSoon) {
      debugPrint(
        'AuthWrapper: Token expiring soon on resume - triggering refresh check',
      );
      // The API service will handle the actual refresh on the next request
      // But we can also proactively trigger a lightweight request to force refresh
      try {
        // Try to get current user - this will trigger token refresh if needed
        await ApiService().getCurrentUser();
        debugPrint('AuthWrapper: Token refresh check completed successfully');
      } catch (e) {
        debugPrint('AuthWrapper: Token refresh check failed: $e');
        // Don't logout here - the API service error handler will handle it
      }
    }
  }

  /// Record every EMI installment, DPS deposit, profit and maturity that has
  /// fallen due, on the plans that collect by themselves.
  ///
  /// Safe to run as often as it likes: each one carries a key that can only
  /// be written once, here or on any other phone.
  Future<void> _collectPlans() async {
    try {
      final recorded = await PlanService(
        ref.read(databaseProvider),
      ).collectDue();
      if (recorded > 0 && mounted) reloadAllData(ref);
    } catch (e) {
      debugPrint('AuthWrapper: collecting plans failed: $e');
    }
  }

  /// Warn, once per date, when the coming week's scheduled payments would
  /// take spendable money below zero. After the plans are collected, so what
  /// was just recorded is in the balance rather than counted as still due.
  Future<void> _warnOfShortfall() async {
    try {
      await ShortfallAlerts.check(
        db: ref.read(databaseProvider),
        prefs: await SharedPreferences.getInstance(),
        show: NotificationService().showShortfallNotification,
      );
    } catch (e) {
      debugPrint('AuthWrapper: shortfall check failed: $e');
    }
  }

  /// Say so when the zakat date is a few days off or here, if the background
  /// check has not already. Shown once each way, whichever gets there first.
  Future<void> _remindZakat() async {
    try {
      final reminder = await ZakatReminders.take();
      if (reminder == null) return;
      await NotificationService().showReminder(
        id: ZakatReminders.notificationId,
        title: reminder.title,
        body: reminder.body,
        data: ZakatReminder.payload,
      );
    } catch (e) {
      debugPrint('AuthWrapper: zakat reminder failed: $e');
    }
  }

  /// Run startup notification checks (subscription expiry, budget alerts, auto-sync)
  Future<void> _runStartupChecks() async {
    debugPrint('AuthWrapper: Running startup notification checks');

    // Check subscription expiry
    final subscriptionChecker = SubscriptionExpiryChecker();
    await subscriptionChecker.checkOnAppOpen(ref);

    // Trigger budget notification check
    ref.read(budgetNotificationProvider.notifier).checkBudgetsNow();

    await _collectPlans();
    await _warnOfShortfall();
    await _remindZakat();

    // Register this phone for push, and tell the server its time zone, so the
    // daily and bill reminders can reach it at the right local time.
    NotificationService().setAuthenticated(true);
    ref.read(notificationPreferencesProvider.notifier).loadPreferences();

    // Trigger auto-sync and start periodic sync
    ref.read(syncNotifierProvider.notifier).triggerAutoSync();
    ref.read(syncNotifierProvider.notifier).startPeriodicSync();
  }

  /// The last step reported to Analytics.
  String? _reportedStep;

  @override
  Widget build(BuildContext context) {
    final step = _buildStep(context);
    _reportStep(step);
    return step;
  }

  /// Every step of getting in — the intro, the terms, signing in, the first
  /// setup — is shown inside this one route, and a route is named once, when
  /// it opens. So Analytics saw them all as the loading screen and could not
  /// say where new people stopped. Each step is reported as it appears.
  void _reportStep(Widget step) {
    // The main screen reports its own tabs.
    if (step is MainNavigationContainer) {
      _reportedStep = null;
      return;
    }
    final name = step.runtimeType.toString();
    // The route itself already reports the loading screen it opens on.
    if (step is AuthLoadingScreen || name.startsWith('_')) return;
    if (name == _reportedStep) return;
    _reportedStep = name;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AnalyticsService().logScreenView(screenName: name);
    });
  }

  Widget _buildStep(BuildContext context) {
    final authState = ref.watch(authProvider);
    final onboardingState = ref.watch(onboardingProvider);

    // What the app holds in memory about an account goes with it. Anything
    // read from the local store already follows the store, which is per
    // account; these come from the server or a device-wide cache, and would
    // otherwise show the next person the last one's chats, notifications and
    // Premium until something happened to reload them.
    ref.listen(authProvider.select((s) => s.userId), (previous, next) {
      if (previous == null || previous == next) return;
      ref.invalidate(premiumProvider);
      ref.invalidate(aiChatProvider);
      ref.invalidate(aiQuotaProvider);
      LocalNotificationLog.clear();
      ref.invalidate(notificationHistoryProvider);
      ref.invalidate(notificationPreferencesProvider);
    });

    // Listen for auth state changes to sync premium status
    ref.listen<AuthState>(authProvider, (previous, next) {
      // Sync premium when subscription tier changes
      if (next.isAuthenticated &&
          next.subscriptionTier != previous?.subscriptionTier) {
        _syncPremiumStatus();
      }
      // Lock premium features and stop sync on logout
      if (previous?.isAuthenticated == true && !next.isAuthenticated) {
        ref.read(premiumProvider.notifier).lockPremiumFeatures();
        ref.read(syncNotifierProvider.notifier).stopPeriodicSync();
        NotificationService().setAuthenticated(false);
        debugPrint(
          'AuthWrapper: User logged out - locked premium features, stopped sync',
        );
      }
    });

    final gate = _gate(authState, onboardingState);

    NativeSplash.remember(
      night: switch (ref.watch(themeProvider.select((t) => t.themeMode))) {
        ThemeMode.system => null,
        final mode => mode == ThemeMode.dark,
      },
      language: Localizations.localeOf(context).languageCode,
    );
    // Sign-in, the terms, the lock: ready as soon as they have been laid out.
    // The app itself waits for its numbers; see [_LaunchStage].
    if (gate is! AuthLoadingScreen && gate is! MainNavigationContainer) {
      WidgetsBinding.instance.addPostFrameCallback((_) => NativeSplash.leave());
    }

    // Loading and the app share one stage, so the dashboard can be built behind
    // the intro; see [_LaunchStage]. Everything else hands over with a short
    // crossfade and a slight settle. Keyed by screen type.
    final staged = gate is AuthLoadingScreen || gate is MainNavigationContainer;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 420),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween(begin: 1.02, end: 1.0).animate(animation),
          child: child,
        ),
      ),
      child: staged
          ? _LaunchStage(
              key: const ValueKey(_LaunchStage),
              content: gate is MainNavigationContainer ? gate : null,
            )
          : KeyedSubtree(key: ValueKey(gate.runtimeType), child: gate),
    );
  }

  /// Which screen the app should be on right now.
  Widget _gate(AuthState authState, OnboardingState onboardingState) {
    // Show loading screen while authentication is initializing
    if (authState.isLoading) {
      return const AuthLoadingScreen();
    }

    // Handle account linking flow
    if (authState.requiresLinking) {
      return const AccountLinkingScreen();
    }

    // If user is authenticated
    if (authState.isAuthenticated) {
      // NOTHING account-scoped may run until the open local store belongs to
      // this account. `AccountStoreCoordinator` switches files asynchronously
      // after sign-in, so acting before it settles would read — and write —
      // whichever store happened to be open, in the worst case the previous
      // account's.
      final storeOwner = ref.watch(activeStoreOwnerProvider);
      if (storeOwner != authState.userId) {
        final waitingSince = _storeWaitSince;
        if (waitingSince == null) {
          // Nothing here rebuilds on its own, so the deadline has to wake us.
          _storeWaitSince = DateTime.now();
          _storeWaitTimer?.cancel();
          _storeWaitTimer = Timer(_storeBindLimit, () {
            if (mounted) setState(() {});
          });
        } else if (DateTime.now().difference(waitingSince) >= _storeBindLimit) {
          // Give the user something they can act on, never a spinner that
          // will not resolve.
          return const StartupRecoveryScreen();
        }
        return const AuthLoadingScreen();
      }
      if (_storeWaitSince != null) {
        _storeWaitSince = null;
        _storeWaitTimer?.cancel();
        _storeWaitTimer = null;
      }

      // The startup flow decides whether this account has data to restore. It
      // is the authority on that question; `onboarding_completed` is not, and
      // never was — it defaults to false and was never backfilled, so an
      // account with years of cloud history reports the same value a brand-new
      // one does.
      final flow = ref.watch(startupFlowProvider);
      if (!_hasStartedFlow) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(startupFlowProvider.notifier).evaluate();
          ref.read(onboardingProvider.notifier).checkOnboardingStatus();
          setState(() {
            _hasStartedFlow = true;
            _hasCheckedOnboarding = true;
          });
        });
        return const AuthLoadingScreen();
      }

      // Anything that cannot proceed without the user gets a screen they can
      // act on — a failed lookup, an unconfirmed subscription, a lapsed one.
      // None of these is ever silently treated as "new user", and none of them
      // may render as a loading screen: that is how a returning user ended up
      // watching a spinner that would never resolve.
      if (flow.needsUserAttention && !flow.startedOfflineByChoice) {
        return _recoveryMayShow()
            ? const StartupRecoveryScreen()
            : const AuthLoadingScreen();
      }
      _clearRecovery(answered: flow.isFinal || flow.startedOfflineByChoice);

      // Still working out what this account holds.
      if (!flow.isSettled && !flow.startedOfflineByChoice) {
        return const AuthLoadingScreen();
      }

      // Show onboarding loading
      if (onboardingState.isLoading) {
        return const AuthLoadingScreen();
      }

      // Post-signup onboarding creates a wallet, so it is gated on the account
      // being confirmed empty — not merely on a flag that says the user has not
      // seen this screen before.
      if (onboardingState.needsOnboarding && flow.mayOfferFirstWallet) {
        return const PostSignupOnboardingScreen();
      }

      // Run startup notification checks once
      if (!_hasRunStartupChecks) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _runStartupChecks();
          setState(() => _hasRunStartupChecks = true);
        });
      }

      // Show lock screen if biometric lock triggered
      if (_isLocked) {
        return LockScreen(onUnlocked: () => setState(() => _isLocked = false));
      }

      // Show main app
      return const MainNavigationContainer();
    }

    _clearRecovery(answered: true);

    // Reset checks when user logs out
    if (_hasCheckedOnboarding || _hasRunStartupChecks || _hasStartedFlow) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _hasCheckedOnboarding = false;
          _hasRunStartupChecks = false;
          _hasStartedFlow = false;
        });
      });
    }

    // If not authenticated, check intro/legal flow
    final introLegalState = ref.watch(introLegalProvider);

    if (!introLegalState.hasSeenIntro) {
      return OnboardingScreen(
        onComplete: () {
          ref.read(introLegalProvider.notifier).markIntroSeen();
        },
      );
    }

    if (!introLegalState.hasAcceptedLegal) {
      return LegalAcceptanceScreen(
        onAccepted: () {
          ref.read(introLegalProvider.notifier).markLegalAccepted();
        },
      );
    }

    return const SignInScreen();
  }
}

/// The intro, and the app coming up underneath it.
///
/// Swapping one for the other meant building the whole dashboard in the middle
/// of the transition. The intro froze while that ran, and the crossfade then
/// revealed skeletons, a blank, and finally the numbers. So the app is mounted
/// *behind* the intro, which lifts as a plain fade once the first numbers are
/// in: the only thing ever revealed is the finished screen.
class _LaunchStage extends ConsumerStatefulWidget {
  const _LaunchStage({super.key, this.content});

  /// The app, once it is safe to show; null while still loading.
  final Widget? content;

  @override
  ConsumerState<_LaunchStage> createState() => _LaunchStageState();
}

class _LaunchStageState extends ConsumerState<_LaunchStage>
    with SingleTickerProviderStateMixin {
  /// The longest the finished app waits on its first numbers. A slow read is
  /// better shown as the dashboard's own skeleton than as more splash.
  static const _longestHold = Duration(milliseconds: 1500);

  /// Reached with the app already there (back from the lock screen, say), there
  /// is nothing to cover.
  late final AnimationController _curtain = AnimationController(
    duration: const Duration(milliseconds: 320),
    value: widget.content == null ? 1 : 0,
    vsync: this,
  )..addStatusListener((_) => setState(() {}));

  late final Animation<double> _fade = CurvedAnimation(
    parent: _curtain,
    curve: Curves.easeOut,
  );

  Timer? _holdTimer;
  bool _lifting = false;

  @override
  void didUpdateWidget(_LaunchStage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.content == null) {
      _holdTimer?.cancel();
      _lifting = false;
      _curtain.value = 1;
    } else if (oldWidget.content == null) {
      _holdTimer = Timer(_longestHold, _lift);
    }
  }

  /// Lifts after the frame in progress, so what it reveals has been laid out.
  void _lift() {
    if (_lifting || !mounted || _curtain.isDismissed) return;
    _lifting = true;
    _holdTimer?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_lifting) return;
      if (NativeSplash.isUp) {
        // Still under the native splash, which does the uncovering.
        _curtain.value = 0;
        NativeSplash.leave();
      } else {
        _curtain.reverse();
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _curtain.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.content;
    if (content != null &&
        !ref.watch(financialDataProvider.select((d) => d.isLoading))) {
      _lift();
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        ?content,
        if (!_curtain.isDismissed)
          IgnorePointer(
            ignoring: content != null,
            child: FadeTransition(
              opacity: _fade,
              child: const AuthLoadingScreen(),
            ),
          ),
      ],
    );
  }
}

/// On the night sky, and on the dark firs at the foot of either picture.
const _onForest = Color(0xFFFFFFFF);

/// The app mark, a 256dp square with the 92dp mark in the middle.
const _splashGlyph = 'assets/launcher/splash-glyph.png';

/// The wait while sign-in and the account store settle.
///
/// At launch this sits under the native splash, already in its finished pose,
/// and is never seen unless the wait runs long. Then the native picture fades
/// into this identical one, and a status line and a money tip come up. After
/// signing in there is no native splash, so it plays the same entrance itself:
/// the mountains rise and the wordmark settles.
///
/// It never holds the app: the wrapper crossfades away the moment the real
/// screen is ready.
class AuthLoadingScreen extends StatefulWidget {
  const AuthLoadingScreen({super.key, this.steps});

  /// Status lines to step through; the playful defaults when null.
  final List<String>? steps;

  @override
  State<AuthLoadingScreen> createState() => _AuthLoadingScreenState();
}

class _AuthLoadingScreenState extends State<AuthLoadingScreen>
    with TickerProviderStateMixin {
  /// How long a wait may be before it needs explaining.
  static const _calm = Duration(milliseconds: 900);

  /// The same under the native splash, whose entrance takes 1.15s of it.
  static const _calmAtLaunch = Duration(milliseconds: 2500);
  Timer? _calmTimer;

  /// The scene's entrance.
  late final AnimationController _intro = AnimationController(
    duration: const Duration(milliseconds: 900),
    value: NativeSplash.isUp ? 1 : 0,
    vsync: this,
  );

  /// The status line and the tip arriving, on a long wait.
  late final AnimationController _wait = AnimationController(
    duration: const Duration(milliseconds: 320),
    vsync: this,
  );

  /// Drives the status line and its progress bar.
  late final AnimationController _loop = AnimationController(
    duration: const Duration(seconds: 8),
    vsync: this,
  );

  late final Animation<double> _sky = CurvedAnimation(
    parent: _intro,
    curve: const Interval(0, .45, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _range = CurvedAnimation(
    parent: _intro,
    curve: const Interval(.05, .9, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _word = CurvedAnimation(
    parent: _intro,
    curve: const Interval(.3, .75, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _tip = CurvedAnimation(
    parent: _wait,
    curve: Curves.easeOutCubic,
  );

  /// One tip per launch.
  late final int _tipIndex = DateTime.now().millisecondsSinceEpoch % 8;

  @override
  void initState() {
    super.initState();
    final atLaunch = NativeSplash.isUp;
    if (!atLaunch) _intro.forward();
    _calmTimer = Timer(atLaunch ? _calmAtLaunch : _calm, () async {
      await NativeSplash.leave();
      if (!mounted) return;
      _wait.forward();
      _loop.repeat();
    });
  }

  @override
  void dispose() {
    _calmTimer?.cancel();
    _intro.dispose();
    _wait.dispose();
    _loop.dispose();
    super.dispose();
  }

  String _tipText(L10n l10n) => switch (_tipIndex) {
    0 => l10n.introTip1,
    1 => l10n.introTip2,
    2 => l10n.introTip3,
    3 => l10n.introTip4,
    4 => l10n.introTip5,
    5 => l10n.introTip6,
    6 => l10n.introTip7,
    _ => l10n.introTip8,
  };

  static const _mark = 92.0;

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final steps =
        widget.steps ??
        [l10n.introStep1, l10n.introStep2, l10n.introStep3, l10n.introStep4];
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final size = MediaQuery.sizeOf(context);
    // Landscape phones: less sky, and no room for the tip.
    final compact = size.height < 640;

    final night = Theme.of(context).brightness == Brightness.dark;
    final ink = night ? _onForest : const Color(0xFF25213F);
    final inkSoft = night ? const Color(0xFFDDDFFF) : const Color(0xFF5B5480);

    final markTop = size.height * (compact ? .07 : .19);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (night ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: Colors.transparent,
          ),
      child: Scaffold(
        backgroundColor: night
            ? const Color(0xFF303571)
            : const Color(0xFFF6E4FA),
        body: AnimatedBuilder(
          animation: Listenable.merge([_intro, _wait, _loop]),
          builder: (context, _) {
            // With motion off, everything is in place and only fades in.
            final still = reduceMotion && _intro.value > 0;
            final range = still ? 1.0 : _range.value;
            final word = still ? 1.0 : _word.value;

            // Steps advance every 1.4s and stay on the last one.
            final elapsed = _loop.lastElapsedDuration?.inMilliseconds ?? 0;
            final step = math.min(elapsed ~/ 1400, steps.length - 1);
            // Eases toward full without ever claiming to be done, since
            // nothing here knows how long the wait really is.
            final progress = 1 - .88 * math.exp(-elapsed / 3500);

            return SizedBox.expand(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Opacity(
                      opacity: _sky.value,
                      child: DecoratedBox(decoration: alpineSky(night)),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: size.height * .55,
                    child: Transform.translate(
                      offset: Offset(0, 48 * (1 - range)),
                      child: Opacity(
                        opacity: _sky.value,
                        child: AlpineRange(night: night, rise: range),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 24,
                    right: 24,
                    top: markTop + _mark + 20,
                    child: Transform.translate(
                      offset: Offset(0, 10 * (1 - word)),
                      child: Opacity(
                        opacity: _word.value,
                        child: Column(
                          children: [
                            Text(
                              l10n.settingsTheAccountant,
                              textAlign: TextAlign.center,
                              style: SunriseType.heroTitle.copyWith(
                                color: ink,
                                fontSize: 32,
                                letterSpacing: -1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.splashTagline,
                              textAlign: TextAlign.center,
                              style: SunriseType.body.copyWith(
                                color: inkSoft,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: (size.width - 256) / 2,
                    top: markTop - (256 - _mark) / 2 + 10 * (1 - word),
                    child: Opacity(
                      opacity: _word.value,
                      child: Image.asset(_splashGlyph, width: 256, height: 256),
                    ),
                  ),

                  // On the dark firs at the foot of the picture, so white in
                  // both modes.
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: MediaQuery.paddingOf(context).bottom + 24,
                    child: Opacity(
                      opacity: _tip.value,
                      child: Column(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            reverseDuration: const Duration(milliseconds: 90),
                            child: Text(
                              steps[step],
                              key: ValueKey(step),
                              textAlign: TextAlign.center,
                              style: SunriseType.label.copyWith(
                                color: _onForest,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: SizedBox(
                              width: 160,
                              height: 5,
                              child: ColoredBox(
                                color: _onForest.withValues(alpha: .25),
                                child: FractionallySizedBox(
                                  alignment: AlignmentDirectional.centerStart,
                                  widthFactor: progress,
                                  child: const ColoredBox(color: _onForest),
                                ),
                              ),
                            ),
                          ),
                          if (!compact) ...[
                            const SizedBox(height: 18),
                            _TipCard(
                              label: l10n.introTipLabel,
                              text: _tipText(l10n),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// A frosted card holding the launch's money tip.
class _TipCard extends StatelessWidget {
  const _TipCard({required this.label, required this.text});

  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SunriseGlass(
      color: _onForest.withValues(alpha: .14),
      radius: BorderRadius.circular(SunriseRadius.card),
      blur: 16,
      border: Border.all(color: _onForest.withValues(alpha: .2)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _onForest.withValues(alpha: .16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Symbols.lightbulb_rounded,
                color: _onForest,
                fill: 1,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: SunriseType.caption.copyWith(
                      color: _onForest.withValues(alpha: .8),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    text,
                    style: SunriseType.label.copyWith(
                      color: _onForest,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
