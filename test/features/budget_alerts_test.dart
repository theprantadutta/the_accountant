import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/features/budgets/services/budget_alerts.dart';

import '../helpers/test_database.dart';

/// A budget is told about when its limit is crossed, not every day after.
void main() {
  late AppDatabase db;
  late String wallet;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = openTestDatabase();
    await db.ensureSystemCategoriesExist();
    wallet = await seedWallet(db);
    await seedBudget(db, amount: 10000, startDate: DateTime(2026, 11, 1));
  });

  tearDown(() => db.close());

  Future<List<BudgetAlert>> takeAt(DateTime now) async => BudgetAlerts.take(
    db: db,
    prefs: await SharedPreferences.getInstance(),
    now: now,
  );

  Future<void> spend(int amount, DateTime date) =>
      seedTransaction(db, walletId: wallet, amount: amount, date: date);

  test('says nothing below the threshold', () async {
    await spend(7900, DateTime(2026, 11, 3));
    expect(await takeAt(DateTime(2026, 11, 4)), isEmpty);
  });

  test('is told once, not again on the days after', () async {
    await spend(8100, DateTime(2026, 11, 3));
    final first = await takeAt(DateTime(2026, 11, 3, 12));
    expect(first.single.percentage, closeTo(81, .01));
    expect(first.single.exceeded, isFalse);
    for (var day = 4; day <= 30; day++) {
      expect(await takeAt(DateTime(2026, 11, day, 9)), isEmpty);
    }
  });

  test('passing the limit is told once more', () async {
    await spend(8100, DateTime(2026, 11, 3));
    await takeAt(DateTime(2026, 11, 3, 12));
    await spend(3000, DateTime(2026, 11, 5));
    expect((await takeAt(DateTime(2026, 11, 5, 12))).single.exceeded, isTrue);
    expect(await takeAt(DateTime(2026, 11, 6)), isEmpty);
  });

  test('a new period starts afresh', () async {
    await spend(8100, DateTime(2026, 11, 3));
    await takeAt(DateTime(2026, 11, 3, 12));
    await spend(8500, DateTime(2026, 12, 2));
    expect(await takeAt(DateTime(2026, 12, 2, 12)), hasLength(1));
  });

  test('stays quiet when alerts are switched off', () async {
    SharedPreferences.setMockInitialValues({BudgetAlerts.enabledKey: false});
    await spend(9900, DateTime(2026, 11, 3));
    expect(await takeAt(DateTime(2026, 11, 4)), isEmpty);
  });
}
