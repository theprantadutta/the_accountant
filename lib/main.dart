import 'dart:async';
import 'package:the_accountant/core/services/native_splash.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import 'package:the_accountant/l10n/app_l10n.dart';
import 'package:the_accountant/app/app.dart';
import 'package:the_accountant/core/utils/env_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:the_accountant/firebase_options.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/core/providers/account_store_provider.dart';
import 'package:the_accountant/core/services/local_store_manager.dart';
import 'package:the_accountant/core/providers/default_wallet_provider.dart';
import 'package:the_accountant/core/providers/theme_provider.dart';
import 'package:the_accountant/core/services/notification_service.dart';
import 'package:the_accountant/core/services/diagnostics.dart';
import 'package:the_accountant/core/constants/background_task_constants.dart';
import 'package:the_accountant/core/services/background_task_service.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    // No app was built in this isolate: read the language from settings so
    // notifications written here are in the user's language.
    await AppL10n.loadSaved();
    switch (taskName) {
      case BackgroundTaskConstants.periodicTaskName:
      case Workmanager.iOSBackgroundTask:
        return await BackgroundTaskService.executePeriodicProcessing();
      case BackgroundTaskConstants.dueDateReminderTaskName:
        return await BackgroundTaskService.executeDueDateReminder(inputData);
      default:
        return true;
    }
  });
}

void main() async {
  // Minimum required before runApp()
  WidgetsFlutterBinding.ensureInitialized();
  // Before any service makes its logger: errors they log reach Crashlytics.
  Diagnostics.installLogging();
  // The native splash plays over start-up; AuthWrapper asks it to leave once
  // there is a finished screen to show.
  NativeSplash.start();
  // Android 15 and later do this anyway; older phones get the same look.
  unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
  // None of these needs another, so none waits for another.
  final prefsLoading = SharedPreferences.getInstance();
  await Future.wait([
    EnvService.init(),
    // Explicit options make init work identically on every platform (Android,
    // iOS, web, Windows) instead of relying on native config files being
    // present. Required: GoogleSignInService accesses FirebaseAuth.instance at
    // provider creation.
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
  ]);

  // Google's test devices are kept out of Analytics; see start().
  unawaited(AnalyticsService().start());

  // Crashlytics runs in release/profile only. In debug we leave Flutter's
  // default error handlers in place so crashes surface in the console instead
  // of being routed to Firebase.
  if (!kDebugMode) {
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
  final prefs = await prefsLoading;

  // The local database is scoped to the account that owns it. Resolve which
  // store file the persisted session should open BEFORE building the app, so
  // the very first frame already reads the right account's data — and, just as
  // importantly, never the previous account's.
  final storeManager = LocalStoreManager(prefs);

  runApp(
    ProviderScope(
      // Riverpod 3 retries a failed provider up to ten times with backoff, and
      // shows "loading" all the while. With our server down that meant about
      // 45 seconds of spinner before a screen could say anything. Screens here
      // show the error and offer their own retry instead.
      retry: (retryCount, error) => null,
      overrides: [
        localStoreManagerProvider.overrideWithValue(storeManager),
        // `databaseProvider` follows the active store file, so switching
        // accounts rebuilds every provider that reads the database instead of
        // leaving stale notifiers pointed at the old file.
        databaseProvider.overrideWith(
          (ref) => ref
              .watch(localStoreManagerProvider)
              .databaseForFile(ref.watch(activeStoreFileProvider)),
        ),
        sharedPreferencesProvider.overrideWithValue(prefs),
        themeProvider.overrideWith((ref) => ThemeNotifier(prefs: prefs)),
      ],
      child: const MyApp(),
    ),
  );

  // Non-essential init runs after first frame is rendered.
  //
  // Nothing here is account-scoped. A database handle captured at this point
  // would be the pre-auth one, and `AccountStoreCoordinator` may switch to a
  // different account's file moments later — so seeding categories or
  // generating recurrences against it would write into a store the signed-in
  // user is not even looking at. That work now hangs off store selection
  // instead; see `AccountStoreCoordinator.prepareActiveStore`.
  _initializeServicesInBackground();
}

/// Initialize device-scoped services that don't need to block the first frame.
///
/// Device-scoped is the operative word: notifications and WorkManager belong to
/// the install, not to whoever is signed in, so they are safe to start before
/// the account store has been resolved.
Future<void> _initializeServicesInBackground() async {
  try {
    await NotificationService().initialize();
  } catch (e) {
    debugPrint('[main] Notification init failed: $e');
  }

  try {
    await Workmanager().initialize(callbackDispatcher);
    await Workmanager().registerPeriodicTask(
      BackgroundTaskConstants.periodicTaskUniqueName,
      BackgroundTaskConstants.periodicTaskName,
      frequency: const Duration(hours: 1),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      constraints: Constraints(networkType: NetworkType.notRequired),
    );
  } catch (e) {
    debugPrint('[main] WorkManager init failed: $e');
  }
}
