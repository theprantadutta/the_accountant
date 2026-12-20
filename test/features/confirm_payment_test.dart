import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_accountant/core/providers/default_wallet_provider.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/data/models/transaction.dart'
    show TransactionSpecialType;
import 'package:the_accountant/features/categories/providers/category_provider.dart';
import 'package:the_accountant/features/recurring/services/recurring_service.dart';
import 'package:the_accountant/features/transactions/providers/upcoming_provider.dart';
import 'package:the_accountant/features/transactions/screens/add_transaction_screen.dart';
import 'package:the_accountant/features/transactions/services/foreign_amount_service.dart';
import 'package:the_accountant/features/transactions/widgets/confirm_payment_dialog.dart';
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart';

import '../helpers/localized_app.dart';
import '../helpers/test_database.dart';

/// A salary or a server bill in dollars comes to a different amount each month.
/// Its schedule asks first, and confirming records that month's amount and the
/// dollars it was.
void main() {
  late AppDatabase db;
  late SharedPreferences prefs;
  late ProviderContainer container;
  late String bank;
  late String baseId;
  late Transaction waiting;

  Future<void> setUpSchedule({bool autoPay = false}) async {
    db = openTestDatabase();
    await db.ensureSystemCategoriesExist();
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    bank = await seedWallet(db, name: 'Bank', currency: 'BDT');
    final category = await seedCategory(db, name: 'Salary', isIncome: true);
    baseId = await seedTransaction(
      db,
      walletId: bank,
      categoryId: category,
      amount: 4794500,
      isIncome: true,
      title: 'Monthly Salary',
      specialType: TransactionSpecialType.repetitive,
      date: DateTime.now().subtract(const Duration(days: 40)),
    );
    final now = DateTime.now();
    final due = now.subtract(const Duration(days: 10));
    await db.addRecurringConfig(
      RecurringConfigsCompanion(
        id: const Value('salary'),
        baseTransactionId: Value(baseId),
        periodLength: const Value(1),
        reoccurrence: const Value('monthly'),
        startDate: Value(due),
        nextOccurrence: Value(due),
        isActive: const Value(true),
        autoPay: Value(autoPay),
        createdAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value(SyncStatus.synced),
      ),
    );
    await RecurringService(database: db).processRecurringTransactions();
    waiting = (await db.getRecurringInstances('salary')).single;
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
    );
    await container.read(walletProvider.notifier).loadWallets();
    await container.read(categoryProvider.notifier).loadCategories();
  }

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Future<Transaction> row() async => (await db.getTransactionById(waiting.id))!;
  Future<int> balance() async => (await db.findWalletById(bank))!.balance;

  test('confirming records the amount, the dollars and the rate', () async {
    await setUpSchedule();
    final before = await balance();
    expect(waiting.isPaid, isFalse);

    final notifier = container.read(upcomingProvider.notifier);
    await notifier.markAsPaid(
      waiting.id,
      amount: 4136000,
      foreign: const ForeignAmount(currency: 'USD', amount: 34000),
    );

    final saved = await row();
    expect(saved.isPaid, isTrue);
    expect(saved.amount, 4136000);
    expect(saved.counterCurrency, 'USD');
    expect(saved.counterAmount, 34000);
    expect(saved.fxRate, closeTo(4136000 / 34000, 1e-9));
    expect(await balance(), before + 4136000);

    // Undo puts all of it back.
    await notifier.markAsUnpaid(waiting.id, amount: waiting.amount);
    final undone = await row();
    expect(undone.isPaid, isFalse);
    expect(undone.amount, 4794500);
    expect(undone.counterCurrency, isNull);
    expect(await balance(), before);
  });

  test('the next payment suggests the dollars recorded last time', () async {
    await setUpSchedule();
    final service = ForeignAmountService(db);
    expect(await service.suggestionFor(waiting), isNull);

    // A fee is charged afresh each time, so it is not suggested.
    await service.apply(
      baseId,
      const ForeignAmount(currency: 'USD', amount: 39000, fee: 5000),
    );
    final suggested = (await service.suggestionFor(waiting))!;
    expect(suggested.currency, 'USD');
    expect(suggested.amount, 39000);
    expect(suggested.fee, 0);
  });

  testWidgets('the dialog returns the amount with the suggested dollars', (
    tester,
  ) async {
    await tester.runAsync(setUpSchedule);
    ConfirmedPayment? result;
    await tester.pumpWidget(
      localizedApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showConfirmPaymentDialog(
              context,
              transaction: waiting,
              wallets: container.read(walletProvider).wallets,
              initialForeign: const ForeignAmount(
                currency: 'USD',
                amount: 34000,
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Amount received'), findsOneWidget);
    expect(find.text(r'$340.00'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('confirm_amount')), '41,360');
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect(result!.amount, 4136000);
    expect(result!.foreign!.amount, 34000);
  });

  Future<void> openForm(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 4800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: localizedApp(
          home: AddTransactionScreen(existingTransaction: waiting),
        ),
      ),
    );
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.text('Update'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump();
  }

  testWidgets('editing a waiting payment does not mark it paid', (
    tester,
  ) async {
    await tester.runAsync(setUpSchedule);
    await openForm(tester);
    await save(tester);
    final saved = await tester.runAsync(row);
    expect(saved!.isPaid, isFalse);
  });

  testWidgets('the ask-first switch on one payment changes its schedule', (
    tester,
  ) async {
    await tester.runAsync(() => setUpSchedule(autoPay: true));
    await openForm(tester);
    final toggle = find.text('Ask before recording each payment');
    expect(toggle, findsOneWidget);
    expect(find.text('Weekly'), findsNothing);
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pump();
    await save(tester);

    final config = await tester.runAsync(
      () => db.findRecurringConfigById('salary'),
    );
    expect(config!.autoPay, isFalse);
    expect(config.syncStatus, SyncStatus.pendingUpdate);
    final saved = await tester.runAsync(row);
    expect(saved!.isPaid, isTrue);
  });
}
