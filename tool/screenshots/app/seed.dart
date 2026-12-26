import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/data_reload.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/data/models/budget.dart' show BudgetPeriod;
import 'package:the_accountant/data/models/transaction.dart'
    show TransactionSpecialType;
import 'package:the_accountant/data/models/wallet.dart' show WalletType;
import 'package:the_accountant/features/budgets/providers/budget_provider.dart';
import 'package:the_accountant/features/objectives/providers/objectives_provider.dart';
import 'package:the_accountant/features/recurring/providers/recurring_provider.dart';
import 'package:the_accountant/features/transactions/providers/transaction_provider.dart';
import 'package:the_accountant/features/transactions/providers/transfer_provider.dart';
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart';

/// [units] of the shared story in this language's money, in minor units.
///
/// One story is told everywhere, in amounts a dollar country would recognise.
/// Each language multiplies it into its own currency (`scale`) and rounds it
/// the way prices there are rounded (`round`, in whole units; 0 keeps cents).
int scaled(Map<String, dynamic> content, num units) {
  final value = units * (content['scale'] as num);
  final round = content['round'] as num;
  if (round == 0) return (value * 100).round();
  return (math.max(1, (value / round).round()) * round * 100).round();
}

Future<String> categoryName(AppDatabase db, String key) async {
  final id = await db.requireSystemCategoryId(key);
  return (await db.getAllCategories()).firstWhere((c) => c.id == id).name;
}

/// The figures the coach and the monthly review quote.
class Words {
  Words(this._values);
  final Map<String, String> _values;

  String fill(String text) => text.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
    final value = _values[m[1]];
    if (value == null) throw ArgumentError('no figure "${m[1]}"');
    return value;
  });
}

/// An ordinary month: day, title (a key in the language file), category,
/// amount, account. Repeated for the months before, a little dearer.
const _month = <(int, String, String, double, String)>[
  (1, 'rent', 'rent', 640, 'bank'),
  (2, 'market', 'groceries', 64.20, 'card'),
  (2, 'coffee', 'food_dining', 4.80, 'cash'),
  (3, 'bus', 'transportation', 22, 'cash'),
  (4, 'lunch', 'food_dining', 14.50, 'cash'),
  (5, 'internet', 'bills_utilities', 39, 'bank'),
  (6, 'coffee', 'food_dining', 4.80, 'cash'),
  (6, 'taxi', 'transportation', 11.40, 'card'),
  (7, 'cinema', 'entertainment', 18, 'card'),
  (8, 'market', 'groceries', 71.35, 'card'),
  (9, 'dinner', 'food_dining', 38.50, 'card'),
  (10, 'electricity', 'bills_utilities', 62.30, 'bank'),
  (11, 'coffee', 'food_dining', 4.80, 'cash'),
  (12, 'pharmacy', 'healthcare', 17.90, 'cash'),
  (13, 'lunch', 'food_dining', 12.90, 'cash'),
  (13, 'bus', 'transportation', 9.50, 'cash'),
  (14, 'shoes', 'shopping', 79, 'card'),
  (15, 'market', 'groceries', 58.40, 'card'),
  (16, 'taxi', 'transportation', 13.20, 'card'),
  (18, 'dinner', 'food_dining', 42, 'card'),
  (19, 'coffee', 'food_dining', 5.20, 'cash'),
  (20, 'books', 'shopping', 27.50, 'card'),
  (21, 'lunch', 'food_dining', 13.40, 'cash'),
  (22, 'market', 'groceries', 66.10, 'card'),
  (23, 'taxi', 'transportation', 12.50, 'card'),
  (24, 'gift', 'shopping', 41.60, 'card'),
  (25, 'lunch', 'food_dining', 15.20, 'cash'),
  (26, 'coffee', 'food_dining', 4.80, 'cash'),
  (26, 'bus', 'transportation', 9.50, 'cash'),
  (27, 'dinner', 'food_dining', 31, 'card'),
  (28, 'market', 'groceries', 40.25, 'card'),
];

const _budgets = {
  'food_dining': 220,
  'groceries': 320,
  'shopping': 200,
  'transportation': 100,
};

/// Fills an empty database through the same notifiers the forms use.
class Seeder {
  Seeder(this._container, this._db, this._content);

  final ProviderContainer _container;
  final AppDatabase _db;
  final Map<String, dynamic> _content;

  Map<String, dynamic> get _titles =>
      _content['titles'] as Map<String, dynamic>;
  String get _currency => _content['currency'] as String;
  int _money(num units) => scaled(_content, units);

  final _wallets = <String, String>{};
  final _categories = <String, String>{};

  Future<Words> run() async {
    final now = DateTime.now();
    DateTime on(int monthsAgo, int day, [int hour = 10]) {
      final last = DateTime(now.year, now.month - monthsAgo + 1, 0).day;
      return DateTime(
        now.year,
        now.month - monthsAgo,
        math.min(day, last),
        hour,
        (day * 7) % 60,
      );
    }

    // The built-in categories are named in English; a user renames them.
    for (final e in (_content['categories'] as Map<String, dynamic>).entries) {
      final id = await _db.requireSystemCategoryId(e.key);
      await (_db.update(_db.categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(name: Value(e.value as String)),
      );
    }

    await _wallet('bank', WalletType.bankAccount, 1650, '#6744DF', main: true);
    await _wallet('savings', WalletType.bankAccount, 9200, '#0EA5E9');
    await _wallet('cash', WalletType.cash, 620, '#10B981');
    await _wallet('card', WalletType.creditCard, 0, '#EC4899', limit: 3000);

    for (final key in {
      for (final row in _month) row.$3,
      'salary',
      'freelance',
      'subscriptions',
      'loan_expense',
    }) {
      _categories[key] = await _db.requireSystemCategoryId(key);
    }

    const dearer = [1.0, 1.12, 1.05, .97];
    for (var ago = 3; ago >= 0; ago--) {
      await _add('salary', 'salary', 2650, 'bank', on(ago, 1, 9), income: true);
      if (on(ago, 12).isBefore(now)) {
        await _add(
          'freelance',
          'freelance',
          ago.isEven ? 380 : 240,
          'bank',
          on(ago, 12, 11),
          income: true,
        );
      }
      for (final (i, (day, title, category, amount, wallet))
          in _month.indexed) {
        final at = on(ago, day, 8 + (i * 5) % 12);
        if (at.isAfter(now)) continue;
        final factor = category == 'rent' ? 1.0 : dearer[ago];
        await _add(title, category, amount * factor, wallet, at);
      }
      // The card is paid off each month, bar the one that is running.
      if (ago > 0) {
        await _move('bank', 'card', 560, on(ago, 28, 18), 'cardPayment');
      }
    }

    final recurring = _container.read(recurringServiceProvider);
    for (final (title, amount, day) in [
      ('streaming', 12.99, 17),
      ('music', 9.99, 21),
    ]) {
      final start = on(3, day);
      final id = await _add(
        title,
        'subscriptions',
        amount,
        'card',
        start,
        special: TransactionSpecialType.subscription,
      );
      await recurring.createRecurringConfig(
        baseTransactionId: id,
        reoccurrence: 'monthly',
        startDate: start,
      );
    }
    await recurring.processRecurringTransactions();

    await _add(
      'lent',
      'loan_expense',
      120,
      'bank',
      on(0, math.max(1, now.day - 9), 18),
      special: TransactionSpecialType.credit,
    );

    final goals = _content['goals'] as Map<String, dynamic>;
    final objectives = _container.read(objectivesServiceProvider);
    for (final (key, target, icon, color, deposits) in [
      ('holiday', 2400, 'flight', '#0EA5E9', [600, 520, 440]),
      ('laptop', 1500, 'work', '#6744DF', [250, 200, 180]),
      ('emergency', 5000, 'medical_services', '#F59E0B', [900, 700, 700]),
    ]) {
      final id = await objectives.createObjective(
        name: goals[key] as String,
        targetAmount: _money(target),
        type: 'goal',
        startDate: on(3, 1),
        endDate: DateTime(now.year, now.month + 8, 1),
        iconName: icon,
        color: color,
        isPinned: key == 'holiday',
      );
      for (final (i, amount) in deposits.indexed) {
        final incoming = await _move(
          'bank',
          'savings',
          amount * .6,
          on(3 - i, 3, 12),
          null,
          title: goals[key] as String,
        );
        await objectives.linkTransaction(id, incoming);
      }
    }

    final budgets = _container.read(budgetProvider.notifier);
    for (final e in _budgets.entries) {
      await budgets.addBudget(
        name: await categoryName(_db, e.key),
        amount: _money(e.value),
        period: BudgetPeriod.monthly,
        startDate: DateTime(now.year, now.month),
        currency: _currency,
        categoryIds: [_categories[e.key]!],
        isPinned: e.key == 'food_dining',
      );
    }

    reloadAllDataWith(_container.invalidate);
    _container.invalidate(objectivesProvider);
    await _container.read(walletProvider.notifier).loadWallets();
    await _container
        .read(transactionProvider.notifier)
        .loadTransactions(silent: true);
    return _figures(now);
  }

  Future<Words> _figures(DateTime now) async {
    final start = DateTime(now.year, now.month);
    final spent = <String, int>{};
    var total = 0, earned = 0;
    for (final t in await _db.getAllTransactions()) {
      if (t.date.isBefore(start) || t.date.isAfter(now)) continue;
      if (!t.isPaid) continue;
      if (t.categoryId == _categories['salary'] ||
          t.categoryId == _categories['freelance']) {
        earned += t.amount;
        continue;
      }
      if (t.isIncome || t.categoryId == _categories['loan_expense']) continue;
      if (!_categories.containsValue(t.categoryId)) continue;
      spent[t.categoryId!] = (spent[t.categoryId!] ?? 0) + t.amount;
      total += t.amount;
    }
    String show(int cents) => cents.formatCurrency(
      _currency,
      useDecimals: _content['decimals'] as bool,
      numberFormat: _content['numberFormat'] as String,
    );
    final short = {
      'food_dining': 'food',
      'groceries': 'groceries',
      'shopping': 'shopping',
      'transportation': 'transport',
    };
    final daysLeft = math.max(
      1,
      DateTime(now.year, now.month + 1, 0).day - now.day,
    );
    return Words({
      'spent': show(total),
      'earned': show(earned),
      'saved': show(earned - total),
      'rent': show(spent[_categories['rent']] ?? 0),
      'days': '$daysLeft',
      for (final e in short.entries) ...{
        e.value: show(spent[_categories[e.key]] ?? 0),
        '${e.value}Budget': show(_money(_budgets[e.key]!)),
        '${e.value}Left': show(
          _money(_budgets[e.key]!) - (spent[_categories[e.key]] ?? 0),
        ),
        '${e.value}PerDay': show(
          (_money(_budgets[e.key]!) - (spent[_categories[e.key]] ?? 0)) ~/
              daysLeft,
        ),
      },
    });
  }

  Future<void> _wallet(
    String key,
    WalletType type,
    num opening,
    String color, {
    bool main = false,
    num? limit,
  }) async {
    final name = (_content['wallets'] as Map<String, dynamic>)[key] as String;
    await _container
        .read(walletProvider.notifier)
        .addWallet(
          name: name,
          currency: _currency,
          balance: opening == 0 ? 0 : _money(opening),
          isDefault: main,
          useDecimals: _content['decimals'] as bool,
          iconName: switch (type) {
            WalletType.bankAccount => 'account_balance',
            WalletType.creditCard => 'credit_card',
            _ => 'wallet',
          },
          color: color,
          walletType: type,
          creditLimit: limit == null ? null : _money(limit),
          billingCycleDay: limit == null ? null : 20,
          paymentDueDay: limit == null ? null : 5,
        );
    _wallets[key] = (await _db.getAllWallets())
        .firstWhere((w) => w.name == name)
        .id;
  }

  Future<String> _add(
    String title,
    String category,
    double amount,
    String wallet,
    DateTime at, {
    bool income = false,
    TransactionSpecialType special = TransactionSpecialType.none,
  }) async {
    final notifier = _container.read(transactionProvider.notifier);
    final id = await notifier.addTransactionFull(
      amount: _money(amount),
      isIncome: income,
      categoryId: _categories[category]!,
      walletId: _wallets[wallet]!,
      dateTime: at,
      title: _titles[title] as String,
      specialType: special,
    );
    if (id == null) {
      final why = _container.read(transactionProvider).errorMessage;
      throw StateError('could not add "$title": $why');
    }
    return id;
  }

  Future<String> _move(
    String from,
    String to,
    num amount,
    DateTime at,
    String? key, {
    String? title,
  }) async {
    final (_, incoming) = await _container
        .read(transferServiceProvider)
        .createTransfer(
          sourceWalletId: _wallets[from]!,
          destinationWalletId: _wallets[to]!,
          amount: _money(amount),
          date: at,
          title: title ?? _titles[key]! as String,
        );
    return incoming;
  }
}
