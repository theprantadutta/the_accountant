import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/features/budgets/domain/budget_engine.dart';
import 'package:the_accountant/features/budgets/providers/budget_provider.dart';
import 'package:the_accountant/features/notifications/models/notification_item.dart'
    show NotificationType;
import 'package:the_accountant/l10n/app_l10n.dart';

/// A budget that has just come close to its limit, or gone past it.
class BudgetAlert {
  const BudgetAlert({
    required this.budgetId,
    required this.name,
    required this.percentage,
  });

  final String budgetId;
  final String name;
  final double percentage;

  bool get exceeded => percentage >= 100;

  /// One per budget, so "spent" replaces "nearly spent".
  int get notificationId => 2000 + budgetId.hashCode % 1000;

  NotificationType get type => exceeded
      ? NotificationType.budgetExceeded
      : NotificationType.budgetWarning;

  // Past the limit and merely close to it are different situations, and one
  // wording for both makes the serious case read like the routine one.
  String get title => exceeded
      ? appL10n.notifOverBudgetTitle(name)
      : appL10n.notifBudgetAlertTitle(name);

  String get body {
    final percent = percentage.toStringAsFixed(0);
    return exceeded
        ? appL10n.notifOverBudgetBody(percent, name)
        : appL10n.notifBudgetAlertBody(percent, name);
  }
}

/// Finds the budgets to warn about, from the app or the background worker.
///
/// Each is told at most twice in one budget period: once on coming close to
/// the limit and once on passing it.
class BudgetAlerts {
  BudgetAlerts._();

  static const enabledKey = 'notification_prefs_budget_alerts_enabled';
  static const thresholdKey = 'notification_prefs_budget_warning_threshold';

  static const _toldPrefix = 'last_budget_notification_';

  /// The alerts due now. Each one returned is recorded as told.
  static Future<List<BudgetAlert>> take({
    required AppDatabase db,
    required SharedPreferences prefs,
    DateTime? now,
  }) async {
    // The app and the background worker each cache their own copy.
    await prefs.reload();
    if (!(prefs.getBool(enabledKey) ?? true)) return const [];
    final threshold = prefs.getDouble(thresholdKey) ?? 80.0;
    final at = now ?? DateTime.now();
    final engine = BudgetEngine(db);

    final due = <BudgetAlert>[];
    for (final row in await db.getAllBudgets()) {
      final budget = BudgetView.fromRow(row);
      // Reaching an income target is not something to be warned about.
      if (budget.isIncome || budget.isArchived) continue;
      if (budget.startDate.isAfter(at)) continue;
      if (budget.endDate != null && !budget.endDate!.isAfter(at)) continue;

      final progress = await engine.progressFor(budget, moment: at);
      if (progress.limit <= 0) continue;
      final percentage = progress.fraction * 100;
      if (percentage < threshold) continue;

      final period = progress.window.start.toIso8601String().substring(0, 10);
      final warned = '$_toldPrefix${budget.id}:$period:warn';
      final over = '$_toldPrefix${budget.id}:$period:over';
      final exceeded = percentage >= 100;
      if (prefs.containsKey(over)) continue;
      if (!exceeded && prefs.containsKey(warned)) continue;

      await prefs.setString(exceeded ? over : warned, at.toIso8601String());
      due.add(
        BudgetAlert(
          budgetId: budget.id,
          name: budget.name,
          percentage: percentage,
        ),
      );
    }
    return due;
  }
}
