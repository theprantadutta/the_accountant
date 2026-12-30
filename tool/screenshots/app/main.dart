/// The app, staged for store screenshots. Never shipped: only
/// `tool/screenshots/capture.py` builds it, under an app id of its own.
///
/// It shows the real screens over a database held in memory, so there is no
/// account, no server and nothing left behind. The script drives it over a
/// port on the device (see docs/SCREENSHOTS.md):
///
///   POST /seed   a file from locales/, as JSON; fills the app with it
///   GET  /show?scene=home&dark=0   answers once the scene has settled, with
///        where its main cards are, for render.py to lift out of the picture
///   GET  /ready?clip=add  sets a clip of the promo video up, standing still
///   GET  /play?clip=add   performs it, for tool/promo/record.py to film
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:drift/native.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/core/domain/regional_preferences.dart';
import 'package:the_accountant/core/providers/default_wallet_provider.dart';
import 'package:the_accountant/core/providers/locale_provider.dart';
import 'package:the_accountant/core/providers/sync_provider.dart';
import 'package:the_accountant/core/providers/theme_provider.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:the_accountant/core/services/native_splash.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_theme.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/data/models/premium_features.dart';
import 'package:the_accountant/features/ai/screens/monthly_summary_screen.dart';
import 'package:the_accountant/features/ai/services/monthly_review_cache.dart';
import 'package:the_accountant/features/ai_assistant/models/chat_message.dart';
import 'package:the_accountant/features/ai_assistant/providers/ai_chat_provider.dart';
import 'package:the_accountant/features/ai_assistant/screens/ai_assistant_screen.dart';
import 'package:the_accountant/features/ai_assistant/services/finance_context_builder.dart';
import 'package:the_accountant/features/authentication/providers/auth_provider.dart';
import 'package:the_accountant/features/backup/services/account_data_key.dart';
import 'package:the_accountant/features/budgets/screens/budget_list_screen.dart';
import 'package:the_accountant/features/encryption/screens/passphrase_screen.dart';
import 'package:the_accountant/features/premium/providers/premium_provider.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/settings/screens/theme_selection_screen.dart';
import 'package:the_accountant/features/transactions/screens/add_transaction_screen.dart';
import 'package:the_accountant/features/wallets/screens/wallet_management_screen.dart';
import 'package:the_accountant/l10n/app_l10n.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/app_background.dart';
import 'package:the_accountant/shared/widgets/main_navigation_container.dart';

import 'seed.dart';
import 'status_bar.dart';

/// An iPad has its own, so it can work beside an iPhone: simulators share the
/// Mac's network. (iOS shows an app no environment to pick one by.)
int get port {
  if (!Platform.isIOS) return 8917;
  final display = PlatformDispatcher.instance.displays.first;
  return display.size.shortestSide / display.devicePixelRatio > 600
      ? 8918
      : 8917;
}

final _stage = GlobalKey<_StageState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AnalyticsService.disabled = true;
  // In memory from here on: nothing of the device's is read or written.
  // ignore: invalid_use_of_visible_for_testing_member
  SharedPreferences.setMockInitialValues({});
  // ignore: invalid_use_of_visible_for_testing_member
  FlutterSecureStorage.setMockInitialValues({});
  NativeSplash.start();
  // The status bar shows the time, mute and whatever else the device is up to.
  // Android's is hidden and a tidy one painted in its place; the iOS
  // simulator can tidy its own.
  if (Platform.isAndroid) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }
  runApp(_Stage(key: _stage));
  unawaited(_serve());
}

Future<void> _serve() async {
  // The screen's size is known once something has been drawn.
  await WidgetsBinding.instance.endOfFrame;
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  debugPrint('screenshots: ready on $port');
  await for (final request in server) {
    try {
      switch (request.uri.path) {
        case '/seed':
          final body = await utf8.decodeStream(request);
          await _stage.currentState!.seed(
            jsonDecode(body) as Map<String, dynamic>,
          );
        case '/show':
          final q = request.uri.queryParameters;
          await _stage.currentState!.show(q['scene']!, dark: q['dark'] == '1');
          request.response.write(jsonEncode(_stage.currentState!.cards()));
        case '/ready':
          await _stage.currentState!.ready(
            request.uri.queryParameters['clip']!,
          );
        case '/play':
          await _stage.currentState!.play(request.uri.queryParameters['clip']!);
      }
    } catch (e, stack) {
      request.response
        ..statusCode = 500
        ..write('$e\n$stack');
    }
    await request.response.close();
  }
}

class _Stage extends StatefulWidget {
  const _Stage({super.key});

  @override
  State<_Stage> createState() => _StageState();
}

class _StageState extends State<_Stage> {
  ProviderContainer? _container;
  AppDatabase? _db;
  Map<String, dynamic> _content = const {};
  var _navigator = GlobalKey<NavigatorState>();

  /// The insets as they were before the bars were hidden.
  EdgeInsets? _insets;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => NativeSplash.leave());
  }

  Future<void> _settle(int ms) async {
    await Future<void>.delayed(Duration(milliseconds: ms));
    await WidgetsBinding.instance.endOfFrame;
  }

  Future<void> seed(Map<String, dynamic> content) async {
    final code = content['app'] as String;
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({
      LocaleNotifier.storageKey: code,
      'has_seen_walkthrough': true,
      'notification_primer_shown': true,
      'encryption_intro_seen_v5': true,
      'privacy_intro_seen': true,
      'voice_fab_enabled': true,
      'voice_fab_asked': true,
      'privacy_hide_amounts': false,
      'coach_disclaimer_seen_v1': true,
    });
    final prefs = await SharedPreferences.getInstance();
    AppL10n.update(Locale(code));
    final db = AppDatabase(NativeDatabase.memory());
    await db.ensureSystemCategoriesExist();
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        databaseProvider.overrideWithValue(db),
        sharedPreferencesProvider.overrideWithValue(prefs),
        authProvider.overrideWith(
          (ref) => _SignedIn(content['name'] as String),
        ),
        themeProvider.overrideWith((ref) => ThemeNotifier(prefs: prefs)),
        aiChatProvider.overrideWith(_StagedChat.new),
        cloudSyncAllowedProvider.overrideWithValue(false),
        accountDataKeyProvider.overrideWithValue(const _NoPassphrase()),
      ],
    );
    container
        .read(premiumProvider.notifier)
        .updateSubscription(tier: SubscriptionTier.premiumYearly);

    final settings = container.read(settingsProvider.notifier);
    await _settle(300); // it loads its saved values first
    await settings.setCurrency(content['currency'] as String);
    await settings.setNumberFormat(content['numberFormat'] as String);
    await settings.setSymbolPosition(
      content['symbolAfter'] == true
          ? SymbolPosition.after
          : SymbolPosition.before,
    );
    await settings.setDateFormat(content['dateFormat'] as String);

    // The app does this as it builds, too late for the coach's own words.
    final regional = container.read(settingsProvider);
    RegionalPreferences.apply(
      symbol: regional.symbolPosition,
      time: regional.timeFormat,
      weekStart: regional.firstDayOfWeek,
    );

    final words = await Seeder(container, db, content).run();
    (container.read(aiChatProvider.notifier) as _StagedChat).stage([
      for (final turn in [content['coach']['before'], content['coach']])
        for (final part in ['question', 'answer'])
          words.fill(turn[part] as String),
    ]);
    _review = words.fill(content['review'] as String);

    final (oldContainer, oldDb) = (_container, _db);
    setState(() {
      _navigator = GlobalKey();
      _container = container;
      _db = db;
      _content = content;
    });
    await _settle(1500);
    oldContainer?.dispose();
    await oldDb?.close();
  }

  String _review = '';

  Future<void> show(String scene, {required bool dark}) async {
    final container = _container!;
    container
        .read(themeProvider.notifier)
        .setMode(dark ? ThemeMode.dark : ThemeMode.light);
    final navigator = _navigator.currentState!;
    navigator.popUntil((r) => r.isFirst);
    await _settle(500);

    void open(Widget screen) =>
        navigator.push(MaterialPageRoute<void>(builder: (_) => screen));
    final now = DateTime.now();

    final l10n = appL10n;
    switch (scene) {
      case 'home':
        await _tap(l10n.navToday, _tabBars);
      case 'wallets':
        open(const WalletManagementScreen());
      case 'stats':
        await _tap(l10n.navStats, _tabBars);
        await _settle(900);
        // The donut: rent would dwarf every other bar.
        await _tap(l10n.statsCategories, const {'SunriseChip'});
      case 'coach':
        open(const AIAssistantScreen());
      case 'add':
        final add = _content['add'] as Map<String, dynamic>;
        final food = container.read(databaseProvider);
        open(
          AddTransactionScreen(
            prefillAmount: scaled(_content, add['amount'] as num) / 100,
            prefillTitle: add['title'] as String,
            prefillCategoryName: await categoryName(food, 'food_dining'),
            prefillDate: DateTime(now.year, now.month, now.day, 13, 10),
          ),
        );
      case 'summary':
        final month = DateTime(now.year, now.month);
        await MonthlyReviewCache.save(
          month,
          await MonthlyReviewCache.fingerprint(
            _db!,
            month: month,
            language: FinanceContextBuilder.languageOf(container.read),
            currency: _content['currency'] as String,
          ),
          _review,
        );
        open(MonthlySummaryScreen(month: month));
      case 'activity':
        await _tap(l10n.navTransactions, _tabBars);
      case 'budgets':
        open(const BudgetListScreen());
      case 'encryption':
        open(const PassphraseScreen());
        await _settle(900);
        await _scrollTo('_PointsCard', 2);
      case 'themes':
        open(const ThemeSelectionScreen());
      default:
        throw ArgumentError('no scene "$scene"');
    }
    await _settle(1800);
  }

  /// Where a finger is, while a clip plays.
  final _finger = ValueNotifier<Offset?>(null);

  void _push(Widget screen) => _navigator.currentState!.push(
    MaterialPageRoute<void>(builder: (_) => screen),
  );

  /// Sets a clip up: what is on screen before anything moves.
  Future<void> ready(String clip) async {
    final container = _container!;
    container.read(themeProvider.notifier).setMode(ThemeMode.light);
    _navigator.currentState!.popUntil((r) => r.isFirst);
    await _settle(500);
    if (clip == 'coach') {
      (container.read(aiChatProvider.notifier) as _StagedChat).clear();
      _push(const AIAssistantScreen());
    } else {
      await _tap(appL10n.navToday, _tabBars);
    }
    await _settle(1500);
  }

  /// Performs a clip of the promo video, at the pace of someone who knows
  /// their way around.
  Future<void> play(String clip) async {
    final l10n = appL10n;
    switch (clip) {
      case 'home':
        await _scroll(560, 1500);
        await _settle(900);
        await _scroll(-560, 1100);
      case 'add':
        final add = _content['add'] as Map<String, dynamic>;
        _push(const AddTransactionScreen());
        await _settle(900);
        await _touch(l10n.txnTapToEnterAmount);
        await _settle(650);
        final amount = scaled(_content, add['amount'] as num) / 100;
        for (final key in '$amount'.replaceFirst(RegExp(r'\.0$'), '').split('')) {
          await _touch(key);
          await _settle(170);
        }
        await _settle(250);
        await _touch(l10n.importDone);
        await _settle(650);
        // No finger: the chosen one moves to the front from under it.
        await _tap(
          await categoryName(_container!.read(databaseProvider), 'food_dining'),
          null,
        );
        await _settle(150);
        await _type(add['title'] as String);
        await _settle(700);
        await _touch(l10n.actionSave);
        await _settle(1600);
      case 'stats':
        await _touch(l10n.navStats, _tabBars);
        await _settle(1300);
        await _touch(l10n.statsCategories, const {'SunriseChip'});
        await _settle(1900);
        await _scroll(420, 1300);
        await _settle(700);
      case 'budgets':
        _push(const BudgetListScreen());
        await _settle(2600);
        await _scroll(260, 1100);
        await _settle(500);
      case 'coach':
        await (_container!.read(aiChatProvider.notifier) as _StagedChat)
            .perform();
        await _settle(1500);
      case 'wallets':
        _push(const WalletManagementScreen());
        await _settle(1700);
        await _scroll(420, 1400);
        await _settle(700);
      case 'encryption':
        _push(const PassphraseScreen());
        await _settle(1300);
        await _scroll(520, 1700);
        await _settle(900);
      case 'dark':
        await _settle(700);
        _container!.read(themeProvider.notifier).setMode(ThemeMode.dark);
        await _settle(1600);
        await _scroll(520, 1400);
        await _settle(800);
      default:
        throw ArgumentError('no clip "$clip"');
    }
  }

  /// Moves the list on top by [by], as a slow flick would.
  Future<void> _scroll(double by, int ms) async {
    ScrollPosition? list;
    // What a finger mid-screen would land on: the shell keeps its other tabs
    // alive, lists and all.
    final view = View.of(context);
    final hit = HitTestResult();
    WidgetsBinding.instance.hitTestInView(
      hit,
      (view.physicalSize / view.devicePixelRatio).center(Offset.zero),
      view.viewId,
    );
    final under = {for (final entry in hit.path) entry.target};
    void visit(Element e) {
      if (e.widget case Offstage(offstage: true)) return;
      if (e case StatefulElement(:final ScrollableState state)
          when state.widget.axis == Axis.vertical &&
              state.position.hasContentDimensions &&
              state.position.maxScrollExtent > 0) {
        final box = e.renderObject;
        if (under.contains(box)) {
          list = state.position;
        }
      }
      e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement!.visitChildren(visit);
    final position = list;
    if (position == null) throw StateError('nothing to scroll');
    await position.animateTo(
      (position.pixels + by).clamp(0, position.maxScrollExtent),
      duration: Duration(milliseconds: ms),
      curve: Curves.easeInOutCubic,
    );
  }

  /// Types into the first text field of the page on top, without the keyboard.
  Future<void> _type(String text) async {
    EditableTextState? field;
    void visit(Element e) {
      if (e.widget case Offstage(offstage: true)) return;
      if (e case StatefulElement(
        :final EditableTextState state,
      ) when ModalRoute.of(e)?.isCurrent ?? false) {
        field ??= state;
      }
      e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement!.visitChildren(visit);
    for (var n = 1; n <= text.length; n++) {
      field!.userUpdateTextEditingValue(
        TextEditingValue(
          text: text.substring(0, n),
          selection: TextSelection.collapsed(offset: n),
        ),
        SelectionChangedCause.keyboard,
      );
      await _settle(42);
    }
  }

  Future<void> _touch(String label, [Set<String>? within]) =>
      _tap(label, within, slowly: true);

  /// Where the cards worth lifting out of a picture are, in pixels.
  Map<String, List<double>> cards() {
    const wanted = {
      '_NetWorthCard',
      '_CoachCard',
      '_SpendingChartCard',
      '_BudgetSummary',
      '_PieCard',
      '_FeaturedWalletCard',
      '_PointsCard',
      '_MessageBubble',
      '_ReviewCard',
      'GradientCard',
    };
    final found = <String, List<double>>{};
    final scale = View.of(context).devicePixelRatio;
    void visit(Element e) {
      if (e.widget case Offstage(offstage: true)) return;
      final name = '${e.widget.runtimeType}';
      if (wanted.contains(name)) {
        final box = e.renderObject;
        if (box is RenderBox && box.attached && box.hasSize) {
          final at = box.localToGlobal(Offset.zero);
          // A list: two bubbles, or three cards, of the same kind.
          var key = name;
          for (var n = 2; found.containsKey(key); n++) {
            key = '$name$n';
          }
          found[key] = [
            for (final v in [at.dx, at.dy, box.size.width, box.size.height])
              v * scale,
          ];
        }
      }
      e.visitChildren(visit);
    }

    // The page on top: a pushed one hides what is under it.
    WidgetsBinding.instance.rootElement!.visitChildren(visit);
    return found;
  }

  /// Brings the [nth] widget of type [name] near the top of its list.
  Future<void> _scrollTo(String name, int nth) async {
    Element? target;
    void visit(Element e) {
      if ('${e.widget.runtimeType}' == name && --nth == 0) target = e;
      if (target == null) e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement!.visitChildren(visit);
    if (target == null) throw StateError('no $name to scroll to');
    await Scrollable.ensureVisible(target!, alignment: .06);
  }

  /// A phone has the one, a tablet the other.
  static const _tabBars = {'SunriseTabBar', 'NavigationRail'};

  /// Taps [label] inside one of [within], the way a finger would: the shell
  /// keeps its place to itself.
  ///
  /// [slowly] shows the finger, and holds it long enough to be seen.
  Future<void> _tap(
    String label,
    Set<String>? within, {
    bool slowly = false,
  }) async {
    Offset? at;
    void visit(Element e) {
      final widget = e.widget;
      if (widget case Offstage(offstage: true)) return;
      if (widget is Text && widget.data == label) {
        final box = e.renderObject;
        var inside = within == null;
        e.visitAncestorElements((a) {
          if (within == null) return false;
          inside = within.contains('${a.widget.runtimeType}');
          return !inside;
        });
        if (inside && box is RenderBox && box.attached && box.hasSize) {
          at = box.localToGlobal(box.size.center(Offset.zero));
        }
      }
      e.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement!.visitChildren(visit);
    if (at == null) throw StateError('no "$label" to tap');
    final tap = at!;
    const id = 91;
    final hand = GestureBinding.instance;
    if (slowly) {
      _finger.value = tap;
      await _settle(120);
      hand.handlePointerEvent(PointerDownEvent(pointer: id, position: tap));
      await _settle(70);
      hand.handlePointerEvent(PointerUpEvent(pointer: id, position: tap));
      _finger.value = null;
      return;
    }
    hand
      ..handlePointerEvent(PointerDownEvent(pointer: id, position: tap))
      ..handlePointerEvent(PointerUpEvent(pointer: id, position: tap));
    await _settle(400);
  }

  @override
  Widget build(BuildContext context) {
    final container = _container;
    if (container == null) {
      return const ColoredBox(color: Color(0xFFF1E2FB));
    }
    return UncontrolledProviderScope(
      key: ObjectKey(container),
      container: container,
      child: Consumer(builder: (context, ref, _) => _app(context, ref)),
    );
  }

  /// The same set-up as `lib/app/app.dart`, minus what needs an account.
  Widget _app(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    AppColors.usePalette(
      theme.paletteFor(MediaQuery.platformBrightnessOf(context)),
    );
    final settings = ref.watch(settingsProvider);
    RegionalPreferences.apply(
      symbol: settings.symbolPosition,
      time: settings.timeFormat,
      weekStart: settings.firstDayOfWeek,
    );
    return MaterialApp(
      navigatorKey: _navigator,
      debugShowCheckedModeBanner: false,
      locale: ref.watch(localeProvider),
      supportedLocales: L10n.supportedLocales,
      localeListResolutionCallback: AppLanguages.resolve,
      localizationsDelegates: const [
        L10n.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      theme: AppTheme.themeFor(theme.colorsFor(Brightness.light)),
      darkTheme: AppTheme.themeFor(theme.colorsFor(Brightness.dark)),
      themeMode: theme.themeMode,
      builder: (context, child) {
        AppL10n.update(Localizations.localeOf(context));
        final page = AppBackground(
          // ignore: deprecated_member_use
          child: MaterialUiCompatibilityBridge(
            child: child ?? const SizedBox.shrink(),
          ),
        );
        if (!Platform.isAndroid) {
          return Stack(
            children: [
              Positioned.fill(child: page),
              Positioned.fill(child: _Finger(at: _finger)),
            ],
          );
        }
        final view = View.of(context);
        _insets ??= EdgeInsets.only(
          top: view.viewPadding.top > 0
              ? view.viewPadding.top / view.devicePixelRatio
              : 32,
          bottom: 20,
        );
        final data = MediaQuery.of(context);
        return MediaQuery(
          data: data.copyWith(padding: _insets, viewPadding: _insets),
          child: Stack(
            children: [
              Positioned.fill(child: page),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: _insets!.top,
                child: TidyStatusBar(
                  dark: Theme.of(context).brightness == Brightness.dark,
                ),
              ),
              Positioned.fill(child: _Finger(at: _finger)),
            ],
          ),
        );
      },
      home: const MainNavigationContainer(),
    );
  }
}

class _SignedIn extends StateNotifier<AuthState> implements AuthNotifier {
  _SignedIn(String name)
    : super(
        AuthState(
          isAuthenticated: true,
          userId: 'screenshots',
          displayName: name,
        ),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A conversation that is already there, instead of one from the server.
class _StagedChat extends AiChatNotifier {
  _StagedChat(super.ref);

  List<String> _said = const [];

  void clear() => state = const AiChatState(historyLoaded: true);

  /// The last question and its answer, arriving the way a real one does.
  Future<void> perform() async {
    final question = ChatMessage.user(text: _said[2], id: 'q');
    ChatMessage reply(String text, {bool done = false}) =>
        ChatMessage.ai(text: text, id: 'a').copyWith(isStreaming: !done);
    state = AiChatState(historyLoaded: true, messages: [question]);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    state = AiChatState(
      historyLoaded: true,
      isLoading: true,
      messages: [question, reply('')],
    );
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    final words = _said[3].split(' ');
    for (var n = 1; n <= words.length; n++) {
      state = AiChatState(
        historyLoaded: true,
        isLoading: true,
        messages: [question, reply(words.take(n).join(' '))],
      );
      await Future<void>.delayed(const Duration(milliseconds: 48));
    }
    state = AiChatState(
      historyLoaded: true,
      messages: [question, reply(_said[3], done: true)],
    );
  }

  /// [said] alternates: the user, the coach, the user, the coach.
  void stage(List<String> said) {
    _said = said;
    final at = DateTime.now().subtract(const Duration(minutes: 1));
    state = AiChatState(
      historyLoaded: true,
      messages: [
        for (final (i, text) in said.indexed)
          i.isEven
              ? ChatMessage.user(text: text, id: '$i', timestamp: at)
              : ChatMessage.ai(text: text, id: '$i', timestamp: at),
      ],
    );
  }

  @override
  Future<void> init() async {}
}

class _NoPassphrase extends AccountDataKey {
  const _NoPassphrase();

  @override
  Future<KeyStatus> status() async =>
      const KeyStatus(protected: false, unlockedHere: false);
}

/// A soft dot where a clip touches the screen.
class _Finger extends StatelessWidget {
  const _Finger({required this.at});

  final ValueNotifier<Offset?> at;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ValueListenableBuilder(
        valueListenable: at,
        builder: (context, spot, _) => _Dot(spot: spot),
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  const _Dot({required this.spot});

  final Offset? spot;

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> {
  Offset _last = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final down = widget.spot != null;
    _last = widget.spot ?? _last;
    return Stack(
      children: [
        Positioned(
          left: _last.dx - 24,
          top: _last.dy - 24,
          child: AnimatedOpacity(
            opacity: down ? 1 : 0,
            duration: Duration(milliseconds: down ? 90 : 260),
            child: AnimatedScale(
              scale: down ? 1 : 1.5,
              duration: Duration(milliseconds: down ? 110 : 280),
              curve: Curves.easeOutCubic,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0x406236E0),
                  border: Border.all(color: const Color(0x99FFFFFF), width: 2),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
