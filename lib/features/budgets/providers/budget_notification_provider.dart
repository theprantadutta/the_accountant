import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/core/services/notification_service.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/features/budgets/services/budget_alerts.dart';

/// Warns about budgets while the app is open. With it closed, the background
/// worker does the same.
class BudgetWatcher {
  BudgetWatcher(this._ref);

  final Ref _ref;

  /// Checks run one after another: two at once both found nothing told yet
  /// and both posted the alert.
  Future<void> _last = Future.value();

  /// Something was spent: say so now if it brought a budget to its limit.
  Future<void> spendingChanged() => _check(quiet: false);

  /// The app was opened. Anything not yet told goes in the inbox without a
  /// notification: a pop-up about old spending, just for opening the app, is
  /// not news.
  Future<void> appOpened() => _check(quiet: true);

  Future<void> _check({required bool quiet}) => _last = _last.then((_) async {
    try {
      final alerts = await BudgetAlerts.take(
        db: _ref.read(databaseProvider),
        prefs: await SharedPreferences.getInstance(),
      );
      for (final alert in alerts) {
        await NotificationService().showBudgetAlert(alert, quiet: quiet);
      }
    } catch (e) {
      debugPrint('BudgetWatcher: check failed: $e');
    }
  });
}

final budgetWatcherProvider = Provider<BudgetWatcher>(BudgetWatcher.new);
