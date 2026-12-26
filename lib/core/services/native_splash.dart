import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The Flutter side of the native animated splash (AlpineSplash.kt and
/// AlpineSplash.swift), which plays over the app from the moment it opens.
abstract final class NativeSplash {
  static const _channel = MethodChannel('the_accountant/splash');

  /// Whether the native splash still covers the app. Only [start] raises it,
  /// so tests and the other platforms never wait for one.
  static bool get isUp => _up;
  static bool _up = false;

  static void start() {
    _up =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
  }

  /// Asks the splash to uncover the app. It finishes its entrance first, and
  /// this completes once it has gone.
  static Future<void> leave() async {
    if (!_up) return;
    _up = false;
    await _call('leave');
  }

  /// Keeps the app's own mode and language for the next launch: the splash
  /// draws before any Dart runs, when only the phone's are known. A null
  /// [night] follows the phone.
  static Future<void> remember({
    required bool? night,
    required String language,
  }) async {
    if (kIsWeb || (night, language) == _remembered) return;
    _remembered = (night, language);
    await _call('remember', {'night': night, 'language': language});
  }

  static (bool?, String)? _remembered;

  static Future<void> _call(String method, [Object? arguments]) async {
    try {
      await _channel.invokeMethod<void>(method, arguments);
    } on MissingPluginException {
      // No native splash here (desktop, tests).
    } on PlatformException catch (e) {
      debugPrint('NativeSplash.$method failed: $e');
    }
  }
}
