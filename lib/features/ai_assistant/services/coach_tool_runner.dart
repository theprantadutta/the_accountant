import 'dart:convert';

import 'package:the_accountant/features/budgets/providers/budget_notification_provider.dart';
import 'package:the_accountant/core/domain/transaction_policy.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/data/models/wallet.dart' show WalletType;
import 'package:the_accountant/features/ai_assistant/services/ai_api.dart';
import 'package:the_accountant/features/ai_assistant/services/finance_context_builder.dart';
import 'package:the_accountant/features/categories/providers/category_provider.dart'
    as cat;
import 'package:the_accountant/data/models/plan.dart';
import 'package:the_accountant/data/models/investment.dart';
import 'package:the_accountant/features/cards/domain/card_statement.dart';
import 'package:the_accountant/features/forecast/providers/forecast_provider.dart';
import 'package:the_accountant/features/forecast/services/cash_flow_forecast_service.dart';
import 'package:the_accountant/features/investments/providers/investments_provider.dart';
import 'package:the_accountant/features/investments/services/investment_service.dart';
import 'package:the_accountant/features/dashboard/providers/net_worth_preferences_provider.dart';
import 'package:the_accountant/features/networth/providers/net_worth_provider.dart';
import 'package:the_accountant/features/networth/services/asset_service.dart';
import 'package:the_accountant/features/networth/services/net_worth_service.dart';
import 'package:the_accountant/features/plans/domain/plan_terms.dart';
import 'package:the_accountant/features/plans/providers/plans_provider.dart';
import 'package:the_accountant/features/plans/services/plan_service.dart';
import 'package:the_accountant/features/credit_debt/providers/credit_debt_provider.dart'
    show creditDebtProvider;
import 'package:the_accountant/features/split/providers/split_provider.dart';
import 'package:the_accountant/features/split/services/split_service.dart';
import 'package:the_accountant/features/transactions/providers/transaction_provider.dart'
    show transactionProvider;
import 'package:the_accountant/features/transactions/providers/transfer_provider.dart'
    show transferProvider;
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart'
    show walletProvider;
import 'package:the_accountant/features/wallets/domain/credit_card_position.dart';
import 'package:the_accountant/features/zakat/domain/zakat_settings.dart';
import 'package:the_accountant/features/zakat/providers/zakat_provider.dart';
import 'package:the_accountant/features/zakat/services/zakat_service.dart';
import 'package:the_accountant/core/domain/default_wallet.dart';
import 'package:the_accountant/features/investments/widgets/investment_labels.dart';
import 'package:the_accountant/features/networth/widgets/net_worth_labels.dart';
import 'package:the_accountant/l10n/app_l10n.dart';

enum CoachActionKind {
  add,
  update,
  delete,

  /// Money moved from an account onto a credit card, any amount of the bill.
  payCard,

  /// A card's statement day, due day or reminder changed.
  cardSettings,

  /// An EMI, loan, DPS or FDR started.
  createPlan,

  /// A plan's next installment, profit or maturity recorded.
  payPlan,

  /// A plan paid off or encashed early.
  closePlan,

  /// A plan's name, reminder or collection changed.
  updatePlan,

  /// A fund, share or other holding started, with what was first bought.
  createInvestment,

  /// Units bought or sold, or a dividend received.
  tradeInvestment,

  /// A holding's price updated, and its value with it.
  updateInvestment,

  /// Land, a home, a car, gold or something else owned, added.
  createAsset,

  /// An asset's value updated by hand.
  updateAsset,

  /// An asset sold, and closed.
  sellAsset,

  /// A bill split with friends: the user's share spent, the rest lent, or
  /// the share owed to whoever paid.
  splitExpense,

  /// Zakat paid, recorded as an expense under the Zakat category.
  payZakat,
}

/// A change the coach wants to make, as the user is shown it before it happens.
class CoachActionPreview {
  final CoachActionKind kind;
  final String title;
  final int amount;
  final String currency;
  final bool isIncome;
  final String? category;
  final String? account;
  final DateTime date;
  final String? notes;

  /// For an update: each field that changes, from and to, already formatted.
  final Map<String, (String, String)> changes;

  /// For a card payment: the rows shown under the amount, already formatted
  /// ("From", "Cash"), in place of category and account.
  final List<(String, String)> lines;

  const CoachActionPreview({
    this.lines = const [],
    required this.kind,
    required this.title,
    required this.amount,
    required this.currency,
    required this.isIncome,
    required this.date,
    this.category,
    this.account,
    this.notes,
    this.changes = const {},
  });
}

/// A write the coach asked for: either something to show and then do, or
/// why it cannot be done.
class CoachPlan {
  final CoachActionPreview? preview;
  final Future<String> Function()? execute;
  final String? error;

  const CoachPlan.ready(CoachActionPreview this.preview, this.execute)
    : error = null;

  const CoachPlan.failed(String this.error) : preview = null, execute = null;
}

/// Runs the money coach's tools against the data on this phone.
///
/// The coach lives on the server but the transactions live here, and for
/// anyone without Premium only here, so every tool is answered by the app.
/// Reads answer straight away. Writes are planned first: the user sees exactly
/// what will change and confirms it, and only then does [CoachPlan.execute]
/// run, through the same notifier the add and edit screens use, so balances,
/// sync and Recently deleted behave exactly as if the user had done it by hand.
///
/// Every answer is JSON. Amounts are in normal units of their own currency
/// (250.5, not cents), dates are yyyy-MM-dd, and names are the user's own.
class CoachToolRunner {
  CoachToolRunner(this._read);

  final ProviderReader _read;

  static const writes = {
    'add_transaction',
    'update_transaction',
    'delete_transaction',
    'pay_card_bill',
    'set_card_schedule',
    'create_plan',
    'pay_plan',
    'close_plan',
    'update_plan',
    'create_investment',
    'trade_investment',
    'update_investment_price',
    'add_asset',
    'update_asset_value',
    'sell_asset',
    'split_expense',
    'pay_zakat',
  };

  static const _maxResults = 50;

  bool isWrite(CoachToolCall call) => writes.contains(call.name);

  /// Every account, read fresh for each call so a change the coach just made
  /// is already reflected.
  List<Wallet> _allWallets = const [];

  Future<void> _load() async =>
      _allWallets = await _read(databaseProvider).getAllWallets();

  /// Answers a read-only tool.
  Future<String> read(CoachToolCall call) async {
    try {
      await _load();
      return switch (call.name) {
        'search_transactions' => await _search(call.args),
        'summarize' => await _summarize(call.args),
        'list_accounts' => await _accounts(),
        'list_categories' => _categories(call.args),
        'card_bills' => await _cardBills(call.args),
        'list_plans' => await _plans(call.args),
        'list_investments' => await _investmentsList(),
        'net_worth' => await _netWorth(),
        'list_assets' => await _assetsList(),
        'cash_flow_forecast' => await _cashFlowForecast(call.args),
        'zakat' => await _zakat(),
        _ => _error('There is no tool called ${call.name}.'),
      };
    } on _ToolError catch (e) {
      return _error(e.message);
    } catch (e) {
      return _error('The app could not run ${call.name}: $e');
    }
  }

  /// Works out what a write would do, without doing it.
  Future<CoachPlan> plan(CoachToolCall call) async {
    try {
      await _load();
      return switch (call.name) {
        'add_transaction' => _planAdd(call.args),
        'update_transaction' => await _planUpdate(call.args),
        'delete_transaction' => await _planDelete(call.args),
        'pay_card_bill' => await _planPayCard(call.args),
        'set_card_schedule' => _planCardSchedule(call.args),
        'create_plan' => await _planCreatePlan(call.args),
        'pay_plan' => await _planPayPlan(call.args),
        'close_plan' => await _planClosePlan(call.args),
        'update_plan' => await _planUpdatePlan(call.args),
        'create_investment' => await _planCreateInvestment(call.args),
        'trade_investment' => await _planTradeInvestment(call.args),
        'update_investment_price' => await _planInvestmentPrice(call.args),
        'add_asset' => await _planAddAsset(call.args),
        'update_asset_value' => await _planUpdateAsset(call.args),
        'sell_asset' => await _planSellAsset(call.args),
        'split_expense' => await _planSplit(call.args),
        'pay_zakat' => await _planPayZakat(call.args),
        _ => CoachPlan.failed(_error('There is no tool called ${call.name}.')),
      };
    } on _ToolError catch (e) {
      return CoachPlan.failed(_error(e.message));
    }
  }

  static String cancelled() =>
      jsonEncode({'status': 'cancelled', 'note': 'The user said no.'});

  // ------------------------------------------------------------------ reads

  Future<String> _search(Map<String, dynamic> args) async {
    final from = _date(args['from']);
    final to = _date(args['to']);
    final kind = (args['kind'] as String?)?.toLowerCase() ?? 'any';
    final categoryId = args['category'] == null
        ? null
        : _category(args['category'] as String).id;
    final walletId = args['account'] == null
        ? null
        : _wallet(args['account'] as String).id;
    final min = _amount(args['min_amount']);
    final max = _amount(args['max_amount']);
    final limit = ((args['limit'] as num?)?.toInt() ?? 25).clamp(
      1,
      _maxResults,
    );
    final tokens = _tokens(args['query'] as String?);

    final names = _categoryNames();
    final wallets = _wallets();
    final rows = (await _read(databaseProvider).getAllTransactions()).where((
      t,
    ) {
      if (from != null && t.date.isBefore(from)) return false;
      if (to != null && !t.date.isBefore(_endOf(to))) return false;
      if (kind != 'any' && _kindOf(t) != kind) return false;
      if (categoryId != null &&
          t.categoryId != categoryId &&
          _parentOf(t.categoryId) != categoryId) {
        return false;
      }
      if (walletId != null && t.walletId != walletId) return false;
      if (min != null && t.amount < min) return false;
      if (max != null && t.amount > max) return false;
      if (tokens.isEmpty) return true;
      final haystack = [
        t.title,
        t.notes ?? '',
        names[t.categoryId] ?? '',
        wallets[t.walletId]?.name ?? '',
        (t.amount / 100).toStringAsFixed(2),
        (t.amount / 100).round().toString(),
      ].join(' ').toLowerCase();
      return tokens.every(haystack.contains);
    }).toList()..sort((a, b) => b.date.compareTo(a.date));

    final currency = _read(defaultCurrencyProvider);
    var spent = 0.0;
    var earned = 0.0;
    for (final t in rows) {
      final value = await _toMain(t.amount, wallets[t.walletId], currency);
      if (TransactionPolicy.countsAsExpense(t)) spent += value;
      if (TransactionPolicy.countsAsIncome(t)) earned += value;
    }

    return jsonEncode({
      'matched': rows.length,
      'shown': rows.length < limit ? rows.length : limit,
      'currency': currency,
      'total_spent': _round(spent),
      'total_earned': _round(earned),
      'note':
          'Totals are in $currency and leave out transfers, balance '
          'corrections and loans.',
      'transactions': [
        for (final t in rows.take(limit)) _describe(t, names, wallets),
      ],
    });
  }

  Future<String> _summarize(Map<String, dynamic> args) async {
    final from = _date(args['from']) ?? (throw _ToolError('from is required.'));
    final to = _date(args['to']) ?? (throw _ToolError('to is required.'));
    final by = (args['by'] as String?)?.toLowerCase() ?? 'category';
    final kind = (args['kind'] as String?)?.toLowerCase();

    final names = _categoryNames();
    final wallets = _wallets();
    final currency = _read(defaultCurrencyProvider);
    final groups = <String, ({double spent, double earned, int count})>{};
    var spent = 0.0;
    var earned = 0.0;

    final rows = (await _read(databaseProvider).getAllTransactions()).where(
      (t) =>
          !t.date.isBefore(from) &&
          t.date.isBefore(_endOf(to)) &&
          TransactionPolicy.countsInAnalytics(t),
    );

    for (final t in rows) {
      final isExpense = TransactionPolicy.countsAsExpense(t);
      final isIncome = TransactionPolicy.countsAsIncome(t);
      if (kind == 'expense' && !isExpense) continue;
      if (kind == 'income' && !isIncome) continue;

      final value = await _toMain(t.amount, wallets[t.walletId], currency);
      final key = switch (by) {
        'account' => wallets[t.walletId]?.name ?? 'Unknown account',
        'month' => _date8(t.date).substring(0, 7),
        'day' => _date8(t.date),
        _ =>
          names[_parentOf(t.categoryId) ?? t.categoryId] ??
              names[t.categoryId] ??
              'Uncategorised',
      };
      final g = groups[key] ?? (spent: 0.0, earned: 0.0, count: 0);
      groups[key] = (
        spent: g.spent + (isExpense ? value : 0),
        earned: g.earned + (isIncome ? value : 0),
        count: g.count + 1,
      );
      if (isExpense) spent += value;
      if (isIncome) earned += value;
    }

    final ordered = groups.entries.toList()
      ..sort(
        (a, b) => by == 'month' || by == 'day'
            ? a.key.compareTo(b.key)
            : (b.value.spent + b.value.earned).compareTo(
                a.value.spent + a.value.earned,
              ),
      );

    return jsonEncode({
      'from': _date8(from),
      'to': _date8(to),
      'currency': currency,
      'total_spent': _round(spent),
      'total_earned': _round(earned),
      'groups': [
        for (final e in ordered.take(60))
          {
            'name': e.key,
            'spent': _round(e.value.spent),
            'earned': _round(e.value.earned),
            'count': e.value.count,
          },
      ],
    });
  }

  Future<String> _accounts() async {
    final wallets = _allWallets;
    return jsonEncode({
      'accounts': [
        for (final w in wallets)
          {
            'name': w.name,
            'type': switch (w.walletType) {
              WalletType.cash => 'cash',
              WalletType.bankAccount => 'bank_account',
              WalletType.creditCard => 'credit_card',
              WalletType.subscription => 'subscription',
              WalletType.deposit => 'deposit',
              WalletType.investment => 'investment',
              WalletType.asset => 'asset',
            },
            'currency': w.currency,
            'balance': (w.balance) / 100,
            if (w.walletType == WalletType.creditCard) ...{
              'owed':
                  CreditCardPosition.of(
                    balance: w.balance,
                    limit: w.creditLimit ?? 0,
                  ).owed /
                  100,
              if (w.creditLimit != null) 'limit': w.creditLimit! / 100,
            },
            if (w.isArchived) 'archived': true,
            if (w.isDefault) 'default': true,
          },
      ],
    });
  }

  String _categories(Map<String, dynamic> args) {
    final kind = (args['kind'] as String?)?.toLowerCase();
    final all = _selectableCategories();
    return jsonEncode({
      'categories': [
        for (final c in all)
          if (kind == null || c.type == kind)
            {
              'name': c.name,
              'kind': c.type,
              if (c.mainCategoryId != null)
                'inside': all
                    .where((p) => p.id == c.mainCategoryId)
                    .firstOrNull
                    ?.name,
            },
      ],
    });
  }

  // ----------------------------------------------------------------- writes

  CoachPlan _planAdd(Map<String, dynamic> args) {
    final amount =
        _amount(args['amount']) ??
        (throw _ToolError('amount is required and must be above 0.'));
    if (amount <= 0) throw _ToolError('amount must be above 0.');
    final isIncome = (args['kind'] as String?)?.toLowerCase() == 'income';
    final title = (args['title'] as String?)?.trim() ?? '';
    final category = args['category'] is String
        ? _category(args['category'] as String, kind: _kindName(isIncome))
        : _guessCategory(title, isIncome);
    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : _defaultWallet();
    final day = _date(args['date']);
    final time = _time(args['time']);
    final now = DateTime.now();
    final base = day ?? now;
    final when = time != null
        ? DateTime(base.year, base.month, base.day, time.hour, time.minute)
        : day == null || _sameDay(day, now)
        ? now
        : DateTime(day.year, day.month, day.day, 12);
    final notes = (args['notes'] as String?)?.trim();

    final preview = CoachActionPreview(
      kind: CoachActionKind.add,
      title: title.isEmpty ? category.name : title,
      amount: amount,
      currency: wallet.currency,
      isIncome: isIncome,
      category: category.name,
      account: wallet.name,
      date: when,
      notes: notes == null || notes.isEmpty ? null : notes,
    );

    return CoachPlan.ready(preview, () async {
      final id = await _read(transactionProvider.notifier).addTransactionFull(
        amount: amount,
        isIncome: isIncome,
        categoryId: category.id,
        walletId: wallet.id,
        dateTime: when,
        title: title.isEmpty ? null : title,
        notes: preview.notes,
      );
      return id == null
          ? _error('The app could not save it.')
          : jsonEncode({'status': 'done', 'id': id});
    });
  }

  Future<CoachPlan> _planUpdate(Map<String, dynamic> args) async {
    final row = await _existing(args['id']);
    final wallets = _wallets();
    final names = _categoryNames();
    final wallet = wallets[row.walletId];

    final isIncome = args['kind'] is String
        ? (args['kind'] as String).toLowerCase() == 'income'
        : row.isIncome;
    final amount = args.containsKey('amount') ? _amount(args['amount']) : null;
    if (amount != null && amount <= 0) {
      throw _ToolError('amount must be above 0.');
    }
    final title = (args['title'] as String?)?.trim();
    final category = args['category'] is String
        ? _category(args['category'] as String, kind: _kindName(isIncome))
        : null;
    final newWallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : null;
    final day = _date(args['date']);
    final time = _time(args['time']);
    final date = day == null && time == null
        ? null
        : DateTime(
            (day ?? row.date).year,
            (day ?? row.date).month,
            (day ?? row.date).day,
            time?.hour ?? row.date.hour,
            time?.minute ?? row.date.minute,
          );
    final notes = (args['notes'] as String?)?.trim();

    final currency = wallet?.currency ?? '';
    final changes = <String, (String, String)>{
      if (amount != null && amount != row.amount)
        'amount': (_money(row.amount, currency), _money(amount, currency)),
      if (isIncome != row.isIncome)
        'kind': (_kindName(row.isIncome), _kindName(isIncome)),
      if (title != null && title != row.title) 'title': (row.title, title),
      if (category != null && category.id != row.categoryId)
        'category': (names[row.categoryId] ?? '', category.name),
      if (newWallet != null && newWallet.id != row.walletId)
        'account': (wallet?.name ?? '', newWallet.name),
      if (date != null && !_sameDay(date, row.date))
        'date': (_date8(row.date), _date8(date)),
      if (date != null &&
          _sameDay(date, row.date) &&
          (date.hour != row.date.hour || date.minute != row.date.minute))
        'time': (_time5(row.date), _time5(date)),
      if (notes != null && notes != (row.notes ?? ''))
        'notes': (row.notes ?? '', notes),
    };
    if (changes.isEmpty) {
      throw _ToolError(
        'Nothing would change; the transaction already says that.',
      );
    }

    final preview = CoachActionPreview(
      kind: CoachActionKind.update,
      title: row.title.isEmpty ? (names[row.categoryId] ?? '') : row.title,
      amount: row.amount,
      currency: currency,
      isIncome: row.isIncome,
      category: names[row.categoryId],
      account: wallet?.name,
      date: row.date,
      changes: changes,
    );

    return CoachPlan.ready(preview, () async {
      await _read(transactionProvider.notifier).updateTransaction(
        id: row.id,
        amount: amount,
        isIncome: isIncome != row.isIncome ? isIncome : null,
        title: title,
        categoryId: category?.id,
        walletId: newWallet?.id,
        date: date,
        notes: notes,
      );
      return jsonEncode({'status': 'done', 'id': row.id});
    });
  }

  Future<CoachPlan> _planDelete(Map<String, dynamic> args) async {
    final row = await _existing(args['id']);
    final wallet = _wallets()[row.walletId];
    final names = _categoryNames();

    final preview = CoachActionPreview(
      kind: CoachActionKind.delete,
      title: row.title.isEmpty ? (names[row.categoryId] ?? '') : row.title,
      amount: row.amount,
      currency: wallet?.currency ?? '',
      isIncome: row.isIncome,
      category: names[row.categoryId],
      account: wallet?.name,
      date: row.date,
    );

    return CoachPlan.ready(preview, () async {
      await _read(transactionProvider.notifier).deleteTransaction(row.id);
      return jsonEncode({
        'status': 'done',
        'note': 'Moved to Recently deleted; it can be restored for 30 days.',
      });
    });
  }

  // ------------------------------------------------------------ card bills

  List<Wallet> get _cards => _selectableWallets
      .where((w) => w.walletType == WalletType.creditCard)
      .toList();

  /// The card a call names, or the only one there is.
  Wallet _card(Object? name) {
    final cards = _cards;
    if (cards.isEmpty) {
      throw _ToolError('There is no credit card account yet.');
    }
    if (name is String && name.trim().isNotEmpty) {
      final match = _byName(cards, name, (w) => w.name);
      if (match != null) return match;
      throw _ToolError(
        'No credit card is called "$name". The cards are: '
        '${cards.map((w) => w.name).join(', ')}.',
      );
    }
    if (cards.length == 1) return cards.single;
    throw _ToolError(
      'Which card? The cards are: ${cards.map((w) => w.name).join(', ')}.',
    );
  }

  Future<CardBill> _billOf(Wallet card) async => CardBill.of(
    card,
    await _read(databaseProvider).getTransactionsByWallet(card.id),
    today: DateTime.now(),
  );

  Future<String> _cardBills(Map<String, dynamic> args) async {
    final cards = args['account'] is String ? [_card(args['account'])] : _cards;
    String status(CardBillStatus s) => switch (s) {
      CardBillStatus.notSetUp => 'dates_not_set',
      CardBillStatus.nothingDue => 'nothing_due',
      CardBillStatus.paid => 'paid',
      CardBillStatus.due => 'due',
      CardBillStatus.dueSoon => 'due_soon',
      CardBillStatus.overdue => 'overdue',
    };
    return jsonEncode({
      'cards': [
        for (final card in cards)
          await _billOf(card).then((bill) {
            final s = bill.latest;
            return {
              'name': card.name,
              'currency': card.currency,
              'statement_day': card.billingCycleDay,
              'due_day': card.paymentDueDay,
              'remind_days_before': card.dueReminderDays,
              'status': status(bill.status),
              if (s != null) ...{
                'statement_date': _date8(s.statementDate),
                'due_date': _date8(s.dueDate),
                'days_until_due': bill.daysUntilDue(DateTime.now()),
                'statement_amount': s.owed / 100,
                'paid_since_statement': s.paid / 100,
                'left_to_pay': s.remaining / 100,
                'spent_since_statement': bill.spentThisCycle / 100,
                'next_statement_date': _date8(bill.nextStatementDate!),
                'earlier_statements': [
                  for (final h in bill.history)
                    {
                      'statement_date': _date8(h.statementDate),
                      'amount': h.owed / 100,
                      'paid': h.paid / 100,
                      'left_unpaid': h.remaining / 100,
                    },
                ],
              },
            };
          }),
      ],
      'note':
          'A bill is what the card owed at the end of its statement day. Any '
          'payment onto the card after that counts toward it, so part '
          'payments are fine: left_to_pay is what remains.',
    });
  }

  Future<CoachPlan> _planPayCard(Map<String, dynamic> args) async {
    final card = _card(args['card'] ?? args['account']);
    final bill = await _billOf(card);
    final remaining = bill.latest?.remaining ?? 0;

    final asked = args.containsKey('amount') ? _amount(args['amount']) : null;
    if (asked != null && asked <= 0) {
      throw _ToolError('amount must be above 0.');
    }
    final amount = asked ?? remaining;
    if (amount <= 0) {
      throw _ToolError(
        'Nothing is left to pay on ${card.name}\'s last bill. Give an amount '
        'to pay it anyway.',
      );
    }

    final from = args['from_account'] is String
        ? _wallet(args['from_account'] as String)
        : _selectableWallets
                  .where(
                    (w) =>
                        w.id != card.id &&
                        w.walletType != WalletType.creditCard,
                  )
                  .firstOrNull ??
              (throw _ToolError('There is no account to pay it from.'));
    if (from.id == card.id) {
      throw _ToolError('A card cannot pay itself; name another account.');
    }

    final day = _date(args['date']);
    final now = DateTime.now();
    final when = day == null || _sameDay(day, now)
        ? now
        : DateTime(day.year, day.month, day.day, 12);
    final left = (remaining - amount).clamp(0, remaining);

    final preview = CoachActionPreview(
      kind: CoachActionKind.payCard,
      title: card.name,
      amount: amount,
      currency: card.currency,
      isIncome: false,
      date: when,
      lines: [
        ('from', from.name),
        ('to', card.name),
        if (bill.latest != null) ...[
          ('bill', bill.latest!.owed.formatCurrency(card.currency)),
          ('left_after', left.formatCurrency(card.currency)),
        ],
      ],
    );

    return CoachPlan.ready(preview, () async {
      final ok = await _read(transferProvider.notifier).createTransfer(
        sourceWalletId: from.id,
        destinationWalletId: card.id,
        amount: amount,
        date: when,
        title: '${card.name} bill payment',
      );
      if (!ok) return _error('The app could not record the payment.');
      return jsonEncode({
        'status': 'done',
        'paid': amount / 100,
        'left_to_pay': left / 100,
        'currency': card.currency,
      });
    });
  }

  CoachPlan _planCardSchedule(Map<String, dynamic> args) {
    final card = _card(args['card'] ?? args['account']);
    int? day(String key) {
      if (!args.containsKey(key)) return null;
      final v = (args[key] as num?)?.toInt();
      if (v == null || v < 1 || v > 31) {
        throw _ToolError('$key must be a day of the month, 1 to 31.');
      }
      return v;
    }

    final statement = day('statement_day') ?? card.billingCycleDay;
    final due = day('due_day') ?? card.paymentDueDay;
    final remind = args.containsKey('remind_days_before')
        ? (args['remind_days_before'] as num?)?.toInt()
        : card.dueReminderDays;
    if (remind == null || remind < 0 || remind > 14) {
      throw _ToolError('remind_days_before must be 0 (off) to 14.');
    }

    String d(int? v) => v == null ? '' : '$v';
    final changes = <String, (String, String)>{
      if (statement != card.billingCycleDay)
        'statement_day': (d(card.billingCycleDay), d(statement)),
      if (due != card.paymentDueDay) 'due_day': (d(card.paymentDueDay), d(due)),
      if (remind != card.dueReminderDays)
        'remind': (d(card.dueReminderDays), d(remind)),
    };
    if (changes.isEmpty) {
      throw _ToolError(
        'Nothing would change; the card is already set that way.',
      );
    }

    final preview = CoachActionPreview(
      kind: CoachActionKind.cardSettings,
      title: card.name,
      amount: 0,
      currency: card.currency,
      isIncome: false,
      date: DateTime.now(),
      changes: changes,
    );
    return CoachPlan.ready(preview, () async {
      await _read(walletProvider.notifier).setCardSchedule(
        id: card.id,
        statementDay: statement,
        dueDay: due,
        reminderDays: remind,
      );
      return jsonEncode({'status': 'done'});
    });
  }

  // ----------------------------------------------------- EMI, loans, DPS, FDR

  PlanService get _planService => _read(planServiceProvider);

  static PlanKind? _planKind(Object? v) =>
      switch ((v as String?)?.toLowerCase()) {
        'emi' => PlanKind.emi,
        'loan' => PlanKind.loan,
        'dps' => PlanKind.dps,
        'fdr' => PlanKind.fdr,
        'insurance' || 'policy' => PlanKind.insurance,
        'sip' => PlanKind.sip,
        'bond' ||
        'savings_certificate' ||
        'sanchayapatra' ||
        'certificate' => PlanKind.bond,
        _ => null,
      };

  /// A premium cycle the model names, as a frequency and an interval.
  static (PlanFrequency, int) _planCycle(Object? v, Object? interval) {
    final every = (interval as num?)?.toInt() ?? 1;
    return switch ((v as String?)?.toLowerCase()) {
      'quarterly' => (PlanFrequency.monthly, 3),
      'half_yearly' ||
      'half-yearly' ||
      'semiannual' => (PlanFrequency.monthly, 6),
      final f => (_planFrequency(f), every < 1 ? 1 : every),
    };
  }

  static PlanFrequency _planFrequency(Object? v) =>
      switch ((v as String?)?.toLowerCase()) {
        'weekly' => PlanFrequency.weekly,
        'yearly' || 'years' => PlanFrequency.yearly,
        _ => PlanFrequency.monthly,
      };

  /// The plan a call names, by id or by name; never a guess between several.
  Future<Plan> _planNamed(Object? ref) async {
    final plans = await _planService.allPlans();
    if (ref is! String || ref.trim().isEmpty) {
      throw _ToolError('Which plan? Use list_plans to find its id or name.');
    }
    final byId = plans.where((p) => p.id == ref).firstOrNull;
    if (byId != null) return byId;
    final match = _byName(plans, ref, (p) => p.name);
    if (match != null) return match;
    throw _ToolError(
      'No plan is called "$ref". The plans are: '
      '${plans.map((p) => p.name).join(', ')}.',
    );
  }

  Future<String> _plans(Map<String, dynamic> args) async {
    final kind = _planKind(args['kind']);
    final wallets = _wallets();
    final rows = <Map<String, Object?>>[];
    for (final plan in await _planService.allPlans()) {
      if (kind != null && plan.kind != kind) continue;
      final p = await _planService.progressOf(plan);
      final next = p.next;
      rows.add({
        'id': plan.id,
        'kind': plan.kind.name,
        'name': plan.name,
        'account': wallets[plan.walletId]?.name,
        'currency': wallets[plan.walletId]?.currency,
        'status': plan.status.name,
        if (plan.provider != null) 'provider': plan.provider,
        if (plan.reference != null) 'reference': plan.reference,
        if (!plan.kind.isFixedDeposit) ...{
          'installment_amount': plan.installmentAmount / 100,
          'installments': plan.installmentCount,
          'frequency': plan.frequency.name,
          if (plan.interval != 1) 'interval': plan.interval,
          'installments_done': p.installmentsDone,
          'paid_so_far': p.paidSoFar / 100,
          'remaining': p.remaining / 100,
          'total_payable': p.totalPayable / 100,
        },
        if (plan.principal > 0) 'principal': plan.principal / 100,
        if (plan.interestRate != null) 'rate': plan.interestRate,
        if (plan.taxRate != null) 'tax_rate': plan.taxRate,
        if (plan.kind.isFixedDeposit) 'payout': plan.payout.name,
        'start_date': _date8(plan.startDate),
        'end_date': _date8(PlanDates.endOf(plan)),
        if (plan.kind == PlanKind.insurance && (plan.maturityAmount ?? 0) > 0)
          'payout_at_end': plan.maturityAmount! / 100,
        if (plan.kind.holdsMoney) ...{
          'maturity_amount': p.events.last.amount / 100,
          'held_now': (wallets[plan.holdingWalletId]?.balance ?? 0) / 100,
        },
        if (next != null)
          'next': {
            'number': next.number,
            'type': next.type.name,
            'date': _date8(next.date),
            'amount': next.amount / 100,
          },
        'auto_collect': plan.autoCollect,
        'remind_days_before': plan.reminderDaysBefore,
      });
    }
    return jsonEncode({'plans': rows});
  }

  Future<CoachPlan> _planCreatePlan(Map<String, dynamic> args) async {
    final kind =
        _planKind(args['kind']) ??
        (throw _ToolError(
          'kind must be emi, loan, dps, fdr, insurance, bond or sip.',
        ));
    final name = (args['name'] as String?)?.trim() ?? '';
    if (name.isEmpty) throw _ToolError('name is required.');
    final existing = (await _planService.allPlans()).where(
      (p) =>
          p.status == PlanStatus.active &&
          p.name.toLowerCase() == name.toLowerCase(),
    );
    if (existing.isNotEmpty) {
      throw _ToolError('A plan called "$name" is already running; use it.');
    }

    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : kind.holdsMoney
        ? (_selectableWallets
                  .where((w) => w.walletType == WalletType.bankAccount)
                  .firstOrNull ??
              _defaultWallet())
        : _defaultWallet();
    if (wallet.walletType.isManaged) {
      throw _ToolError('A plan is paid from an ordinary account.');
    }
    final count = (args['installments'] as num?)?.toInt() ?? 0;
    if (count < 1) throw _ToolError('installments is required, at least 1.');
    final (frequency, interval) = kind == PlanKind.insurance
        ? _planCycle(args['frequency'], args['interval'])
        : (_planFrequency(args['frequency']), 1);
    final rate = kind == PlanKind.insurance
        ? null
        : (args['rate'] as num?)?.toDouble();
    final tax = kind.holdsMoney ? (args['tax_rate'] as num?)?.toDouble() : null;
    final amount = _amount(args['amount']) ?? 0;
    var installment = _amount(args['installment_amount']) ?? 0;
    int? maturity = _amount(args['maturity_amount']);
    final payout = switch ((args['payout'] as String?)?.toLowerCase()) {
      'monthly' => PlanPayout.monthly,
      'quarterly' => PlanPayout.quarterly,
      _ => PlanPayout.atMaturity,
    };
    final provider = (args['provider'] as String?)?.trim();
    final reference = (args['reference'] as String?)?.trim();
    final now = DateTime.now();
    final day = _date(args['start_date']);
    final start = day == null
        ? DateTime(now.year, now.month, now.day, 10)
        : DateTime(day.year, day.month, day.day, 10);

    switch (kind) {
      case PlanKind.emi:
      case PlanKind.loan:
        if (installment <= 0) {
          if (amount <= 0) {
            throw _ToolError(
              'Give installment_amount, or amount to work it out.',
            );
          }
          installment = PlanMath.installmentFor(
            principal: amount,
            annualRate: rate,
            count: count,
            frequency: frequency,
          );
        }
      case PlanKind.dps:
        if (installment <= 0) {
          throw _ToolError('installment_amount is required.');
        }
        maturity ??= PlanMath.dpsMaturity(
          installment: installment,
          annualRate: rate,
          count: count,
          frequency: frequency,
        );
      case PlanKind.insurance:
        if (installment <= 0) {
          throw _ToolError('installment_amount, the premium, is required.');
        }
      case PlanKind.sip:
        if (installment <= 0) {
          throw _ToolError('installment_amount, each SIP, is required.');
        }
      case PlanKind.fdr:
      case PlanKind.bond:
        if (amount <= 0) {
          throw _ToolError('amount, the sum deposited, is required.');
        }
        if (frequency == PlanFrequency.weekly) {
          throw _ToolError('It runs for months or years.');
        }
        maturity ??= PlanMath.fdrMaturity(
          principal: amount,
          annualRate: rate,
          months: count * (frequency == PlanFrequency.yearly ? 12 : 1),
        );
    }
    final category = args['category'] is String
        ? _category(args['category'] as String, kind: 'expense')
        : null;
    final investment = kind == PlanKind.sip
        ? await _investmentNamed(args['investment'])
        : null;
    final autoCollect = args['auto_collect'] as bool? ?? true;
    final remind = (args['remind_days_before'] as num?)?.toInt() ?? 3;
    final c = wallet.currency;

    final draft = PlanDraft(
      kind: kind,
      name: name,
      walletId: wallet.id,
      startDate: start,
      principal: amount,
      installmentAmount: installment,
      installmentCount: count,
      frequency: frequency,
      interval: interval,
      interestRate: rate,
      maturityAmount: maturity,
      payout: payout,
      autoCollect: autoCollect,
      reminderDaysBefore: remind,
      categoryId: category?.id,
      loanReceived: args['loan_received'] as bool? ?? true,
      provider: provider,
      reference: reference,
      taxRate: tax,
      investmentId: investment?.id,
    );

    final cycle = switch ((frequency, interval)) {
      (PlanFrequency.monthly, 3) => 'quarterly',
      (PlanFrequency.monthly, 6) => 'half_yearly',
      _ => frequency.name,
    };
    final fixed = kind.isFixedDeposit;
    final periodic = fixed && payout != PlanPayout.atMaturity;
    final preview = CoachActionPreview(
      kind: CoachActionKind.createPlan,
      title: '$name (${kind.name.toUpperCase()})',
      amount: fixed ? amount : installment,
      currency: c,
      isIncome: false,
      date: start,
      lines: [
        ('account', wallet.name),
        if (investment != null) ('buys', investment.name),
        if (provider != null && provider.isNotEmpty) ('provider', provider),
        if (reference != null && reference.isNotEmpty) ('reference', reference),
        if (!fixed) ...[
          (
            kind == PlanKind.insurance ? 'premiums' : 'installments',
            '$count × ${installment.formatCurrency(c)} ($cycle)',
          ),
          ('total', (installment * count).formatCurrency(c)),
        ] else
          (
            'term',
            '$count ${frequency == PlanFrequency.yearly ? 'years' : 'months'}',
          ),
        if (amount > 0 && !fixed)
          (
            switch (kind) {
              PlanKind.loan => 'borrowed',
              PlanKind.insurance => 'sum_assured',
              _ => 'principal',
            },
            amount.formatCurrency(c),
          ),
        if (rate != null) ('rate', '$rate%'),
        if (tax != null) ('tax', '$tax%'),
        if (maturity != null && maturity > 0 && !periodic)
          (
            kind == PlanKind.insurance ? 'payout_at_end' : 'maturity',
            maturity.formatCurrency(c),
          ),
        if (periodic)
          (
            'payout',
            switch (payout) {
              PlanPayout.monthly => appL10n.planPayoutMonthly,
              PlanPayout.quarterly => appL10n.planPayoutQuarterly,
              PlanPayout.atMaturity => appL10n.planPayoutAtMaturity,
            },
          ),
        ('auto_collect', autoCollect ? appL10n.coachYes : appL10n.coachNo),
      ],
    );

    return CoachPlan.ready(preview, () async {
      final id = await _planService.create(draft);
      final recorded = autoCollect ? await _planService.collectDue() : 0;
      await _refresh();
      final plan = (await _planService.findPlan(id))!;
      final progress = await _planService.progressOf(plan);
      final held = plan.holdingWalletId == null
          ? null
          : (await _read(
              databaseProvider,
            ).findWalletById(plan.holdingWalletId!))?.balance;
      final account = await _read(
        databaseProvider,
      ).findWalletById(plan.walletId);
      // Said in full: "recorded 0" for an FDR, whose deposit is made when it
      // opens, read to the model as the deposit not having happened.
      return jsonEncode({
        'status': 'done',
        'id': id,
        'installments_recorded_now': recorded,
        if (fixed) 'deposited_now': amount / 100,
        if (kind == PlanKind.loan && draft.loanReceived)
          'received_now': amount / 100,
        if (held != null) 'held_in_deposit': held / 100,
        'installments_done': progress.installmentsDone,
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  Future<CoachPlan> _planPayPlan(Map<String, dynamic> args) async {
    final plan = await _planNamed(args['plan'] ?? args['id'] ?? args['name']);
    if (plan.status != PlanStatus.active) {
      throw _ToolError('${plan.name} has already ended.');
    }
    final progress = await _planService.progressOf(plan);
    final next =
        progress.next ??
        (throw _ToolError('Everything on ${plan.name} is recorded.'));
    final wallet = _wallets()[plan.walletId];
    final c = wallet?.currency ?? '';
    final preview = CoachActionPreview(
      kind: CoachActionKind.payPlan,
      title: plan.name,
      amount: next.amount,
      currency: c,
      isIncome: next.type != PlanEventType.installment,
      date: DateTime.now(),
      lines: [
        ('account', wallet?.name ?? ''),
        (
          'which',
          switch (next.type) {
            PlanEventType.installment =>
              '${next.number} of ${plan.installmentCount}',
            PlanEventType.profit => 'profit, payment ${next.number}',
            PlanEventType.maturity => 'maturity',
          },
        ),
        ('due', _date8(next.date)),
        if (next.type == PlanEventType.installment)
          ('left_after', (progress.remaining - next.amount).formatCurrency(c)),
      ],
    );
    return CoachPlan.ready(preview, () async {
      await _planService.payNext(plan.id);
      await _refresh();
      final after = await _planService.progressOf(
        (await _planService.findPlan(plan.id))!,
      );
      return jsonEncode({
        'status': 'done',
        'installments_done': after.installmentsDone,
        'remaining': after.remaining / 100,
      });
    });
  }

  Future<CoachPlan> _planClosePlan(Map<String, dynamic> args) async {
    final plan = await _planNamed(args['plan'] ?? args['id'] ?? args['name']);
    if (plan.status != PlanStatus.active) {
      throw _ToolError('${plan.name} has already ended.');
    }
    final progress = await _planService.progressOf(plan);
    final wallets = _wallets();
    final c = wallets[plan.walletId]?.currency ?? '';
    final amount = _amount(args['amount']);
    final saving = plan.kind.holdsMoney;
    final insurance = plan.kind == PlanKind.insurance;
    final held = wallets[plan.holdingWalletId]?.balance ?? 0;
    final preview = CoachActionPreview(
      kind: CoachActionKind.closePlan,
      title: plan.name,
      amount: saving
          ? held + (amount ?? 0)
          : insurance
          ? (amount ?? 0)
          : (amount ?? progress.remaining),
      currency: c,
      isIncome: saving || insurance,
      date: DateTime.now(),
      lines: [
        ('account', wallets[plan.walletId]?.name ?? ''),
        if (saving) ('held', held.formatCurrency(c)),
        if (saving && amount != null) ('profit', amount.formatCurrency(c)),
        if (insurance) ('surrender_value', (amount ?? 0).formatCurrency(c)),
        if (!saving && !insurance)
          ('left', progress.remaining.formatCurrency(c)),
      ],
    );
    return CoachPlan.ready(preview, () async {
      await _planService.closeEarly(plan.id, amount: amount);
      await _refresh();
      return jsonEncode({'status': 'done', 'plan': plan.name});
    });
  }

  Future<CoachPlan> _planUpdatePlan(Map<String, dynamic> args) async {
    final plan = await _planNamed(args['plan'] ?? args['id']);
    final name = (args['name'] as String?)?.trim();
    final auto = args['auto_collect'] as bool?;
    final remind = (args['remind_days_before'] as num?)?.toInt();
    final maturity = _amount(args['maturity_amount']);
    final c = _wallets()[plan.walletId]?.currency ?? '';
    final changes = <String, (String, String)>{
      if (name != null && name.isNotEmpty && name != plan.name)
        'title': (plan.name, name),
      if (auto != null && auto != plan.autoCollect)
        'auto_collect': (
          plan.autoCollect ? appL10n.coachYes : appL10n.coachNo,
          auto ? appL10n.coachYes : appL10n.coachNo,
        ),
      if (remind != null && remind != plan.reminderDaysBefore)
        'remind': ('${plan.reminderDaysBefore}', '$remind'),
      if (maturity != null && maturity != plan.maturityAmount)
        'maturity': (
          (plan.maturityAmount ?? 0).formatCurrency(c),
          maturity.formatCurrency(c),
        ),
    };
    if (changes.isEmpty) throw _ToolError('Nothing would change.');
    final preview = CoachActionPreview(
      kind: CoachActionKind.updatePlan,
      title: plan.name,
      amount: 0,
      currency: c,
      isIncome: false,
      date: DateTime.now(),
      changes: changes,
    );
    return CoachPlan.ready(preview, () async {
      await _planService.update(
        plan.id,
        name: name,
        autoCollect: auto,
        reminderDaysBefore: remind,
        maturityAmount: maturity,
      );
      await _refresh();
      return jsonEncode({'status': 'done'});
    });
  }

  /// The screens read the notifiers; a plan writes underneath them.
  // ------------------------------------------------- funds, shares, SIPs

  InvestmentService get _investmentService => _read(investmentServiceProvider);

  static InvestmentKind _investmentKind(Object? v) =>
      switch ((v as String?)?.toLowerCase()) {
        'stock' || 'share' || 'shares' || 'equity' => InvestmentKind.stock,
        'other' || 'gold' || 'crypto' => InvestmentKind.other,
        _ => InvestmentKind.fund,
      };

  /// The holding a call names, by id, name or symbol.
  Future<Investment> _investmentNamed(Object? ref) async {
    final all = await _investmentService.all();
    if (ref is! String || ref.trim().isEmpty) {
      throw _ToolError(
        'Which investment? Use list_investments to find its name.',
      );
    }
    final exact = all.where(
      (i) =>
          i.id == ref ||
          (i.symbol != null && i.symbol!.toLowerCase() == ref.toLowerCase()),
    );
    if (exact.isNotEmpty) return exact.first;
    final match = _byName(all, ref, (i) => i.name);
    if (match != null) return match;
    throw _ToolError(
      all.isEmpty
          ? 'No investments are tracked yet; create_investment adds one.'
          : 'No investment is called "$ref". They are: '
                '${all.map((i) => i.name).join(', ')}.',
    );
  }

  static String _unitsText(double u) =>
      u == u.roundToDouble() ? u.toStringAsFixed(0) : '$u';

  static double? _units(Object? v) => switch (v) {
    num n => n.toDouble(),
    String s => double.tryParse(s.trim()),
    _ => null,
  };

  Map<String, Object?> _holdingJson(InvestmentHolding h) {
    final i = h.investment;
    return {
      'id': i.id,
      'name': i.name,
      'kind': i.kind.name,
      if (i.symbol != null) 'symbol': i.symbol,
      'currency': h.currency,
      'units': h.units,
      'price': i.price / 100,
      if (i.priceDate != null) 'price_date': _date8(i.priceDate!),
      'value': h.value / 100,
      'put_in': h.putIn / 100,
      'taken_out': h.takenOut / 100,
      'gain': h.gain / 100,
      if (h.gainPercent != null)
        'gain_percent': double.parse(h.gainPercent!.toStringAsFixed(2)),
    };
  }

  Future<String> _investmentsList() async {
    final holdings = await _investmentService.holdings();
    return jsonEncode({
      'investments': [for (final h in holdings) _holdingJson(h)],
    });
  }

  Future<CoachPlan> _planCreateInvestment(Map<String, dynamic> args) async {
    final name = (args['name'] as String?)?.trim() ?? '';
    if (name.isEmpty) throw _ToolError('name is required.');
    final existing = (await _investmentService.all()).where(
      (i) => i.name.toLowerCase() == name.toLowerCase(),
    );
    if (existing.isNotEmpty) {
      throw _ToolError(
        '$name is already tracked; use trade_investment to buy more.',
      );
    }
    final kind = _investmentKind(args['kind']);
    final symbol = (args['symbol'] as String?)?.trim();
    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : _defaultWallet();
    final amount = _amount(args['amount']) ?? 0;
    final units = _units(args['units']);
    final fee = _amount(args['fee']) ?? 0;
    if (amount > 0 && (units == null || units <= 0)) {
      throw _ToolError('units is required with amount: how many were bought.');
    }
    final c = wallet.currency;
    final preview = CoachActionPreview(
      kind: CoachActionKind.createInvestment,
      title: name,
      amount: amount,
      currency: c,
      isIncome: false,
      date: DateTime.now(),
      lines: [
        ('kind', kind.label(appL10n)),
        if (symbol != null && symbol.isNotEmpty) ('symbol', symbol),
        if (amount > 0) ...[
          ('account', wallet.name),
          ('units', _unitsText(units!)),
          ('per_unit', (amount / units).round().formatCurrency(c)),
          if (fee > 0) ('fee', fee.formatCurrency(c)),
        ],
      ],
    );
    return CoachPlan.ready(preview, () async {
      final id = await _investmentService.create(
        InvestmentDraft(
          name: name,
          kind: kind,
          symbol: symbol,
          currency: c,
          useDecimals: wallet.useDecimals,
        ),
      );
      if (amount > 0) {
        await _investmentService.buy(
          id,
          fromWalletId: wallet.id,
          amount: amount,
          units: units,
          fee: fee,
        );
      }
      await _refresh();
      final h = await _investmentService.holdingOf(
        (await _investmentService.find(id))!,
      );
      final account = await _read(databaseProvider).findWalletById(wallet.id);
      return jsonEncode({
        'status': 'done',
        'investment': h == null ? null : _holdingJson(h),
        if (amount > 0 && account != null)
          'account_balance_now': account.balance / 100,
      });
    });
  }

  Future<CoachPlan> _planTradeInvestment(Map<String, dynamic> args) async {
    final i = await _investmentNamed(args['investment'] ?? args['name']);
    final holding = (await _investmentService.holdingOf(i))!;
    final action = (args['action'] as String?)?.toLowerCase() ?? 'buy';
    if (action != 'buy' && action != 'sell' && action != 'dividend') {
      throw _ToolError('action must be buy, sell or dividend.');
    }
    final c = holding.currency;
    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : (_selectableWallets.where((w) => w.currency == c).firstOrNull ??
              _defaultWallet());
    final amount = _amount(args['amount']) ?? 0;
    if (amount <= 0) throw _ToolError('amount is required.');
    final units = _units(args['units']);
    final fee = _amount(args['fee']) ?? 0;
    if (action == 'sell') {
      if (units == null || units <= 0) {
        throw _ToolError('units is required to sell.');
      }
      if (units > holding.units + 1e-6) {
        throw _ToolError('Only ${holding.units} units of ${i.name} are held.');
      }
    }
    final preview = CoachActionPreview(
      kind: CoachActionKind.tradeInvestment,
      title:
          '${i.name}: ${switch (action) {
            'sell' => appL10n.coachTradeSell,
            'dividend' => appL10n.coachTradeDividend,
            _ => appL10n.coachTradeBuy,
          }}',
      amount: amount,
      currency: c,
      isIncome: action != 'buy',
      date: DateTime.now(),
      lines: [
        ('account', wallet.name),
        if (units != null && action != 'dividend') ...[
          ('units', _unitsText(units)),
          ('per_unit', (amount / units).round().formatCurrency(c)),
        ],
        if (fee > 0 && action != 'dividend') ('fee', fee.formatCurrency(c)),
        ('held', _unitsText(holding.units)),
      ],
    );
    return CoachPlan.ready(preview, () async {
      switch (action) {
        case 'buy':
          await _investmentService.buy(
            i.id,
            fromWalletId: wallet.id,
            amount: amount,
            units: units,
            fee: fee,
          );
        case 'sell':
          await _investmentService.sell(
            i.id,
            toWalletId: wallet.id,
            amount: amount,
            units: units!,
            fee: fee,
          );
        default:
          await _investmentService.dividend(
            i.id,
            toWalletId: wallet.id,
            amount: amount,
          );
      }
      await _refresh();
      final after = await _investmentService.holdingOf(
        (await _investmentService.find(i.id))!,
      );
      final account = await _read(databaseProvider).findWalletById(wallet.id);
      return jsonEncode({
        'status': 'done',
        'investment': after == null ? null : _holdingJson(after),
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  Future<CoachPlan> _planInvestmentPrice(Map<String, dynamic> args) async {
    final i = await _investmentNamed(args['investment'] ?? args['name']);
    final holding = (await _investmentService.holdingOf(i))!;
    final price = _amount(args['price']) ?? 0;
    if (price <= 0) throw _ToolError('price, for one unit, is required.');
    final c = holding.currency;
    final newValue = (holding.units * price).round();
    final preview = CoachActionPreview(
      kind: CoachActionKind.updateInvestment,
      title: i.name,
      amount: newValue,
      currency: c,
      isIncome: newValue >= holding.value,
      date: DateTime.now(),
      changes: {
        'price': (i.price.formatCurrency(c), price.formatCurrency(c)),
        'value': (holding.value.formatCurrency(c), newValue.formatCurrency(c)),
      },
    );
    return CoachPlan.ready(preview, () async {
      await _investmentService.updatePrice(i.id, price);
      await _refresh();
      final after = await _investmentService.holdingOf(
        (await _investmentService.find(i.id))!,
      );
      return jsonEncode({
        'status': 'done',
        'investment': after == null ? null : _holdingJson(after),
      });
    });
  }

  // ---- net worth and assets ----

  AssetService get _assetService => _read(assetServiceProvider);

  /// What the user is worth, from the same summary the home card and the net
  /// worth screen show, and how it has moved over the last year.
  Future<String> _netWorth() async {
    final currency = _read(defaultCurrencyProvider);
    final includeCards = _read(creditCardsInNetWorthProvider);
    final service = _read(netWorthServiceProvider);
    final s = await service.summary(currency, includeCreditCards: includeCards);
    final history = await service.history(
      currency,
      includeCreditCards: includeCards,
      months: 12,
    );
    return jsonEncode({
      'currency': currency,
      'total': s.total / 100,
      'breakdown': {
        'cash_and_bank': s[NetWorthPart.cash] / 100,
        if (includeCards) 'cards': s[NetWorthPart.cards] / 100,
        'deposits': s[NetWorthPart.deposits] / 100,
        'investments': s[NetWorthPart.investments] / 100,
        'assets': s[NetWorthPart.assets] / 100,
        'lent': s[NetWorthPart.lent] / 100,
        'borrowed': s[NetWorthPart.borrowed] / 100,
      },
      'includes_credit_cards': includeCards,
      'note':
          'Lent is money others still owe the user; borrowed is what the '
          'user still owes, already negative. The last history month is '
          'today.',
      'history': [
        for (final p in history)
          {
            'month': _date8(p.month).substring(0, 7),
            'net_worth': p.value / 100,
          },
      ],
    });
  }

  // ---- forecast ----

  /// Events listed in a forecast answer. A 90-day forecast with daily
  /// schedules can run to hundreds; the totals cover them all either way.
  static const _maxForecastEvents = 40;

  Future<String> _cashFlowForecast(Map<String, dynamic> args) async {
    final days =
        switch (args['days']) {
          num n => n.toInt(),
          String s => int.tryParse(s.trim()),
          _ => null,
        } ??
        CashFlowForecastService.ranges.first;
    if (!CashFlowForecastService.ranges.contains(days)) {
      throw _ToolError('days must be 30, 60 or 90.');
    }
    final f = await _read(cashFlowForecastServiceProvider).forecast(days: days);
    final shortfall = f.shortfall;
    final lowest = f.lowest;
    return jsonEncode({
      'currency': f.currency,
      'from': _date8(f.start),
      'to': _date8(f.end),
      'starting_balance': f.startingBalance / 100,
      'ending_balance': f.endingBalance / 100,
      'lowest': {'amount': lowest.balance / 100, 'date': _date8(lowest.date)},
      'shortfall': shortfall == null
          ? null
          : {
              'date': _date8(shortfall.date),
              'short_by': f.shortfallAmount / 100,
              'going_out_that_day': [
                for (final e in f.shortfallEvents) _forecastEventJson(e),
              ],
            },
      'money_in': f.moneyIn / 100,
      'money_out': f.moneyOut / 100,
      'counts':
          'cash and bank accounts; scheduled items only, not everyday '
          'spending',
      if (f.unconverted > 0) 'left_out_for_no_exchange_rate': f.unconverted,
      'events_total': f.events.length,
      'events': [
        for (final e in f.events.take(_maxForecastEvents))
          _forecastEventJson(e),
      ],
    });
  }

  Map<String, Object?> _assetJson(AssetHolding a) => {
    'id': a.id,
    'name': a.name,
    'kind': a.kind.key,
    'currency': a.currency,
    'value': a.value / 100,
    'paid': a.cost / 100,
    if (a.received > 0) 'sold_for': a.received / 100,
    'change': a.change / 100,
    if (a.changePercent != null)
      'change_percent': double.parse(a.changePercent!.toStringAsFixed(2)),
    if (a.isClosed) 'sold': true,
  };

  Future<String> _assetsList() async => jsonEncode({
    'assets': [for (final a in await _assetService.all()) _assetJson(a)],
  });

  /// An asset still owned, by id or name.
  Future<AssetHolding> _assetNamed(Object? ref) async {
    if (ref is! String || ref.trim().isEmpty) {
      throw _ToolError('Which asset? Use list_assets to find its name.');
    }
    final owned = (await _assetService.all())
        .where((a) => !a.isClosed)
        .toList();
    final match =
        owned.where((a) => a.id == ref).firstOrNull ??
        _byName(owned, ref, (a) => a.name);
    if (match != null) return match;
    throw _ToolError(
      owned.isEmpty
          ? 'No assets are tracked yet; add_asset adds one.'
          : 'No asset is called "$ref". They are: '
                '${owned.map((a) => a.name).join(', ')}.',
    );
  }

  /// An account money can really come from or go to: not a card's bill, a
  /// deposit, a holding or another asset.
  Wallet _ordinaryWallet(Object? name, {String? currency}) {
    final options = _selectableWallets
        .where((w) => !w.walletType.isManaged)
        .toList();
    if (name is String && name.trim().isNotEmpty) {
      final match = _byName(options, name, (w) => w.name);
      if (match != null) return match;
      throw _ToolError(
        'No account is called "$name". The accounts are: '
        '${options.map((w) => w.name).join(', ')}.',
      );
    }
    return options
            .where(
              (w) =>
                  w.currency == currency &&
                  w.walletType != WalletType.creditCard,
            )
            .firstOrNull ??
        resolveDefaultWallet(options) ??
        (throw _ToolError('There is no account to use.'));
  }

  Future<CoachPlan> _planAddAsset(Map<String, dynamic> args) async {
    final name = (args['name'] as String?)?.trim() ?? '';
    if (name.isEmpty) throw _ToolError('name is required.');
    final owned = (await _assetService.all()).where(
      (a) => !a.isClosed && a.name.toLowerCase() == name.toLowerCase(),
    );
    if (owned.isNotEmpty) {
      throw _ToolError(
        '$name is already tracked; use update_asset_value to change it.',
      );
    }
    final kind = AssetKind.parse(args['kind'] as String?);
    final value = _amount(args['value']) ?? 0;
    if (value <= 0) throw _ToolError('value, what it is worth, is required.');
    final from = args['paid_from'] == null
        ? null
        : _ordinaryWallet(args['paid_from']);
    final paid = _amount(args['paid']);
    if (paid != null && paid <= 0) throw _ToolError('paid must be above 0.');
    final String currency = from?.currency ?? _read(defaultCurrencyProvider);
    final preview = CoachActionPreview(
      kind: CoachActionKind.createAsset,
      title: name,
      amount: value,
      currency: currency,
      isIncome: false,
      date: DateTime.now(),
      lines: [
        ('kind', kind.label(appL10n)),
        if (from != null) ...[
          ('account', from.name),
          ('paid', (paid ?? value).formatCurrency(currency)),
        ],
      ],
    );
    return CoachPlan.ready(preview, () async {
      final id = await _assetService.create(
        name: name,
        kind: kind,
        currency: currency,
        value: value,
        useDecimals: from?.useDecimals ?? true,
        paidFromWalletId: from?.id,
        paid: paid,
      );
      await _refresh();
      final a = await _assetService.find(id);
      final account = from == null
          ? null
          : await _read(databaseProvider).findWalletById(from.id);
      return jsonEncode({
        'status': 'done',
        'asset': a == null ? null : _assetJson(a),
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  // ---- split ----

  SplitService get _splitService => _read(splitServiceProvider);

  static bool _isMe(String name) =>
      const {'me', 'i', 'you', 'myself', 'self'}.contains(name.toLowerCase());

  static List<String> _names(Object? v) => switch (v) {
    List l => [
      for (final x in l)
        if (x is String && x.trim().isNotEmpty) x.trim(),
    ],
    String s => [
      for (final x in s.split(','))
        if (x.trim().isNotEmpty) x.trim(),
    ],
    _ => const [],
  };

  Future<CoachPlan> _planSplit(Map<String, dynamic> args) async {
    final total =
        _amount(args['amount']) ??
        (throw _ToolError('amount, the whole bill, is required.'));
    final title = (args['title'] as String?)?.trim() ?? '';
    // Names the user already has in Lend & borrow keep their spelling, so
    // the preview shows exactly whose list each share joins.
    final known = await _splitService.knownPeople();
    String spelled(String name) =>
        known.where((k) => k.toLowerCase() == name.toLowerCase()).firstOrNull ??
        name;
    final people = [
      for (final n in _names(args['people']))
        if (!_isMe(n)) spelled(n),
    ];
    final paidByArg = (args['paid_by'] as String?)?.trim();
    var paidBy = paidByArg == null || paidByArg.isEmpty || _isMe(paidByArg)
        ? null
        : spelled(paidByArg);
    if (paidBy != null) {
      final listed = people
          .where((p) => p.toLowerCase() == paidBy!.toLowerCase())
          .firstOrNull;
      // Whoever paid was in on the bill, even when the coach did not list
      // them; and they are called what the list calls them.
      if (listed == null) {
        people.add(paidBy);
      } else {
        paidBy = listed;
      }
    }
    if (people.isEmpty) {
      throw _ToolError('people is required: who else was in on the bill.');
    }
    final includeMe = args['include_me'] is bool
        ? args['include_me'] as bool
        : true;

    final amounts = <String?, int>{};
    final shares = args['shares'];
    if (shares is Map && shares.isNotEmpty) {
      for (final e in shares.entries) {
        final name = '${e.key}'.trim();
        final v =
            _amount(e.value) ??
            (throw _ToolError('The share for $name is not an amount.'));
        amounts[_isMe(name) ? null : spelled(name)] = v;
      }
    }

    final category = args['category'] is String
        ? _category(args['category'] as String, kind: 'expense')
        : _guessCategory(title, false);
    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : _defaultWallet();
    if (wallet.walletType.isManaged) {
      throw _ToolError(
        '${wallet.name} cannot pay a bill; name another account.',
      );
    }
    final day = _date(args['date']);
    final now = DateTime.now();
    final when = day == null || _sameDay(day, now)
        ? now
        : DateTime(day.year, day.month, day.day, 12);

    final draft = SplitDraft(
      title: title,
      total: total,
      walletId: wallet.id,
      categoryId: category.id,
      people: people,
      includeMe: includeMe,
      paidBy: paidBy,
      mode: amounts.isEmpty ? SplitMode.equal : SplitMode.exact,
      amounts: amounts,
      date: when,
    );
    final List<SplitShare> parts;
    try {
      parts = SplitService.shares(draft);
    } on ArgumentError catch (e) {
      throw _ToolError('${e.message}');
    }

    final c = wallet.currency;
    final preview = CoachActionPreview(
      kind: CoachActionKind.splitExpense,
      title: title.isEmpty ? category.name : title,
      amount: total,
      currency: c,
      isIncome: false,
      category: category.name,
      account: wallet.name,
      date: when,
      lines: [
        if (paidBy != null) ('paid_by', paidBy),
        for (final s in parts)
          (
            s.isMe ? 'your_share' : 'person:${s.person}',
            s.amount.formatCurrency(c),
          ),
      ],
    );

    return CoachPlan.ready(preview, () async {
      final id = await _splitService.record(draft);
      await _refresh();
      await _read(creditDebtProvider.notifier).loadData();
      final account = await _read(databaseProvider).findWalletById(wallet.id);
      return jsonEncode({
        'status': 'done',
        'split_id': id,
        'shares': [
          for (final s in parts)
            {
              'name': s.person ?? 'me',
              'amount': s.amount / 100,
              if (!s.isMe && paidBy == null) 'owes_you': true,
              if (s.isMe && paidBy != null) 'you_owe': paidBy,
            },
        ],
        'note': paidBy == null
            ? 'Your share is spending; what the others owe is in Lend & borrow.'
            : 'Your share is spending, owed to $paidBy in Lend & borrow.',
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  Future<CoachPlan> _planUpdateAsset(Map<String, dynamic> args) async {
    final a = await _assetNamed(args['asset'] ?? args['name']);
    final value = _amount(args['value']);
    if (value == null || value < 0) {
      throw _ToolError('value, what it is worth now, is required.');
    }
    final c = a.currency;
    final preview = CoachActionPreview(
      kind: CoachActionKind.updateAsset,
      title: a.name,
      amount: value,
      currency: c,
      isIncome: value >= a.value,
      date: DateTime.now(),
      changes: {'value': (a.value.formatCurrency(c), value.formatCurrency(c))},
    );
    return CoachPlan.ready(preview, () async {
      await _assetService.revalue(a.id, value);
      await _refresh();
      final after = await _assetService.find(a.id);
      return jsonEncode({
        'status': 'done',
        'asset': after == null ? null : _assetJson(after),
      });
    });
  }

  Future<CoachPlan> _planSellAsset(Map<String, dynamic> args) async {
    final a = await _assetNamed(args['asset'] ?? args['name']);
    final amount = _amount(args['amount']) ?? 0;
    if (amount <= 0) throw _ToolError('amount, what it sold for, is required.');
    final to = _ordinaryWallet(args['account'], currency: a.currency);
    final c = a.currency;
    final preview = CoachActionPreview(
      kind: CoachActionKind.sellAsset,
      title: a.name,
      amount: amount,
      currency: c,
      isIncome: true,
      date: DateTime.now(),
      lines: [('to', to.name), ('value', a.value.formatCurrency(c))],
    );
    return CoachPlan.ready(preview, () async {
      await _assetService.sell(a.id, toWalletId: to.id, amount: amount);
      await _refresh();
      final after = await _assetService.find(a.id);
      final account = await _read(databaseProvider).findWalletById(to.id);
      return jsonEncode({
        'status': 'done',
        'asset': after == null ? null : _assetJson(after),
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  static Map<String, Object?> _forecastEventJson(ForecastEvent e) => {
    'date': _date8(e.date),
    'title': e.title,
    'amount': e.amount / 100,
    'direction': e.isIncome ? 'in' : 'out',
    'source': switch (e.source) {
      ForecastSource.plan => 'plan',
      ForecastSource.cardBill => 'card_bill',
      ForecastSource.recurring => 'recurring',
      ForecastSource.upcoming => 'upcoming',
      ForecastSource.loan => 'loan',
    },
    'kind': e.kind.name,
    if (e.expected) 'expected': true,
    if (e.overdue) 'overdue': true,
  };

  // ---- zakat ----

  ZakatService get _zakatService => _read(zakatServiceProvider);

  /// The same calculation the Zakat screen shows, with the user's own
  /// settings and in their own currency.
  Future<ZakatReport> _zakatReport() async => _zakatService.compute(
    await ZakatSettingsStore.load(),
    currency: _read(defaultCurrencyProvider),
  );

  Future<String> _zakat() async {
    final r = await _zakatReport();
    final basis = r.basis.name;
    double m(int v) => v / 100;
    return jsonEncode({
      'currency': r.currency,
      'basis': basis,
      'nisab_grams': r.basis.grams,
      'price_per_gram': r.pricePerGram == 0 ? null : m(r.pricePerGram),
      'nisab': r.nisab == null ? null : m(r.nisab!),
      'lines': [
        for (final l in r.lines)
          {
            'group': l.group.name,
            'name': l.group == ZakatGroup.paid
                ? 'zakat paid this year'
                : l.name,
            'amount': m(l.amount),
            if (l.currency != r.currency)
              'held_as': '${m(l.original)} ${l.currency}',
            if (l.deduct) 'deducted': true,
            'counted': l.included,
          },
      ],
      'wealth': m(r.wealth),
      'deductions': m(r.deductions),
      'net': m(r.net),
      'meets_nisab': r.meetsNisab,
      if (r.meetsNisab == false) 'short_of_nisab_by': m(r.shortfall),
      'zakat_due': m(r.due),
      'paid_this_year': m(r.paid),
      'left_to_pay': m(r.left),
      'year_started': _date8(r.yearStart),
      'next_zakat_date': r.nextDate == null ? null : _date8(r.nextDate!),
      'assumptions': [
        'Zakat is 2.5% of net zakatable wealth once it reaches the nisab: '
            '${r.basis.grams} g of $basis at the price per gram the user '
            'entered.',
        'Counted: cash and bank balances, savings deposits, investments at '
            'their latest value, gold and silver kept as assets, money lent '
            'and amounts the user added. Land, a home or a car are not '
            'counted unless the user switched them on as held for trade.',
        'Deducted as debts due now: money borrowed and credit card dues.',
        'Zakat already paid this year is added back to the wealth, so paying '
            'does not lower what was due.',
        'Lines with counted false were switched off by the user.',
        if (r.nisab == null)
          'No price per gram of $basis is set, so the nisab cannot be checked '
              'yet; the user enters it on the Zakat screen.',
        if (r.nextDate == null)
          'No zakat date is set, so payments are counted over the last 354 '
              'days.',
      ],
    });
  }

  Future<CoachPlan> _planPayZakat(Map<String, dynamic> args) async {
    final r = await _zakatReport();
    final c = r.currency;
    final ordinary = _selectableWallets
        .where((w) => !w.walletType.isManaged)
        .toList();
    final wallet = args['account'] is String
        ? _wallet(args['account'] as String)
        : (ordinary
                  .where(
                    (w) =>
                        w.currency == c &&
                        w.walletType != WalletType.creditCard,
                  )
                  .firstOrNull ??
              _defaultWallet());
    if (wallet.walletType.isManaged) {
      throw _ToolError(
        '${wallet.name} is a deposit, investment or asset; pay zakat from an '
        'ordinary account.',
      );
    }
    final given = _amount(args['amount']);
    if (given == null && wallet.currency != c) {
      throw _ToolError(
        'amount is required, in ${wallet.currency}, to pay from '
        '${wallet.name}.',
      );
    }
    final amount = given ?? r.left;
    if (amount <= 0) {
      throw _ToolError(
        r.due == 0
            ? 'No zakat is due on the figures the app has; give an amount to '
                  'record a payment anyway.'
            : 'This year\'s zakat is already paid; give an amount to record '
                  'more.',
      );
    }
    final day = _date(args['date']);
    final now = DateTime.now();
    final when = day == null || _sameDay(day, now)
        ? now
        : DateTime(day.year, day.month, day.day, 12);
    final preview = CoachActionPreview(
      kind: CoachActionKind.payZakat,
      title: appL10n.zakatTitle,
      amount: amount,
      currency: wallet.currency,
      isIncome: false,
      date: when,
      lines: [
        ('account', wallet.name),
        if (r.due > 0 && wallet.currency == c)
          (
            'left_after',
            (r.left > amount ? r.left - amount : 0).formatCurrency(c),
          ),
      ],
    );
    return CoachPlan.ready(preview, () async {
      final id = await _zakatService.pay(
        walletId: wallet.id,
        amount: amount,
        date: when,
      );
      await _refresh();
      final after = await _zakatReport();
      final account = await _read(databaseProvider).findWalletById(wallet.id);
      return jsonEncode({
        'status': 'done',
        'id': id,
        'paid_this_year': after.paid / 100,
        'left_to_pay': after.left / 100,
        if (account != null) 'account_balance_now': account.balance / 100,
      });
    });
  }

  Future<void> _refresh() async {
    await _read(transactionProvider.notifier).loadTransactions(silent: true);
    await _read(walletProvider.notifier).loadWallets();
    await _read(budgetWatcherProvider).spendingChanged();
  }

  // ---------------------------------------------------------------- helpers

  Future<Transaction> _existing(Object? id) async {
    if (id is! String || id.isEmpty) {
      throw _ToolError('id is required; find it with search_transactions.');
    }
    final row = await _read(databaseProvider).findTransactionById(id);
    if (row == null || row.deletedAt != null) {
      throw _ToolError(
        'No transaction has id $id. Search again and use an id from the results.',
      );
    }
    if (TransactionPolicy.isTransfer(row)) {
      throw _ToolError(
        'That is one side of a transfer between accounts. Transfers can only '
        'be changed in the app, so both sides stay matched.',
      );
    }
    if (TransactionPolicy.isCreditOrDebt(row) ||
        TransactionPolicy.isSettlement(row)) {
      throw _ToolError(
        'That is a loan or a loan repayment. Change it from Lend & borrow so '
        'what is owed stays right.',
      );
    }
    return row;
  }

  Map<String, Object?> _describe(
    Transaction t,
    Map<String, String> names,
    Map<String, Wallet> wallets,
  ) => {
    'id': t.id,
    'date': _date8(t.date),
    'title': t.title,
    'amount': t.amount / 100,
    'currency': wallets[t.walletId]?.currency,
    'kind': _kindOf(t),
    'category': names[t.categoryId],
    'account': wallets[t.walletId]?.name,
    if ((t.notes ?? '').isNotEmpty) 'notes': t.notes,
    if (TransactionPolicy.isAdjustment(t)) 'is': 'balance correction',
    if (TransactionPolicy.isCreditOrDebt(t)) 'is': 'loan',
    if (TransactionPolicy.isSettlement(t)) 'is': 'loan repayment',
    if (!t.isPaid) 'paid': false,
  };

  String _kindOf(Transaction t) => TransactionPolicy.isTransfer(t)
      ? 'transfer'
      : (t.isIncome ? 'income' : 'expense');

  static String _kindName(bool isIncome) => isIncome ? 'income' : 'expense';

  List<cat.Category> _selectableCategories() =>
      _read(cat.categoryProvider).selectable.where((c) => !c.isSystem).toList();

  Map<String, String> _categoryNames() => {
    for (final c in _read(cat.categoryProvider).categories) c.id: c.name,
  };

  String? _parentOf(String? categoryId) => _read(
    cat.categoryProvider,
  ).categories.where((c) => c.id == categoryId).firstOrNull?.mainCategoryId;

  Map<String, Wallet> _wallets() => {for (final w in _allWallets) w.id: w};

  List<Wallet> get _selectableWallets =>
      _allWallets.where((w) => !w.isArchived).toList();

  cat.Category _category(String name, {String? kind}) {
    final options = _selectableCategories()
        .where((c) => kind == null || c.type == kind)
        .toList();
    final match = _byName(options, name, (c) => c.name);
    if (match != null) return match;
    throw _ToolError(
      'No ${kind ?? ''} category is called "$name". The categories are: '
      '${options.map((c) => c.name).take(40).join(', ')}.',
    );
  }

  cat.Category _guessCategory(String title, bool isIncome) {
    final options = _selectableCategories()
        .where((c) => c.type == _kindName(isIncome))
        .toList();
    if (options.isEmpty) {
      throw _ToolError('There are no ${_kindName(isIncome)} categories yet.');
    }
    final words = _tokens(title);
    for (final c in options) {
      final name = c.name.toLowerCase();
      if (words.any((w) => w.length > 2 && name.contains(w))) return c;
    }
    const fallbacks = ['other', 'others', 'miscellaneous', 'misc', 'general'];
    return options.firstWhere(
      (c) => fallbacks.contains(c.name.toLowerCase()),
      orElse: () => options.first,
    );
  }

  Wallet _wallet(String name) {
    final options = _selectableWallets;
    final match = _byName(options, name, (w) => w.name);
    if (match != null) return match;
    throw _ToolError(
      'No account is called "$name". The accounts are: '
      '${options.map((w) => w.name).join(', ')}.',
    );
  }

  Wallet _defaultWallet() =>
      resolveDefaultWallet(_selectableWallets) ??
      (throw _ToolError('There is no account to add it to.'));

  /// Exact name first, then one that contains it; never a guess between several.
  static T? _byName<T>(List<T> items, String name, String Function(T) nameOf) {
    final wanted = name.trim().toLowerCase();
    final exact = items.where((i) => nameOf(i).toLowerCase() == wanted);
    if (exact.isNotEmpty) return exact.first;
    final partial = items
        .where((i) => nameOf(i).toLowerCase().contains(wanted))
        .toList();
    return partial.length == 1 ? partial.first : null;
  }

  Future<double> _toMain(int cents, Wallet? wallet, String currency) async {
    final from = wallet?.currency ?? currency;
    if (from == currency) return cents / 100;
    try {
      return await _read(
        currencyServiceProvider,
      ).convert(cents / 100, from, currency);
    } catch (_) {
      return cents / 100;
    }
  }

  static List<String> _tokens(String? text) => (text ?? '')
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();

  static int? _amount(Object? value) => switch (value) {
    num n => (n * 100).round(),
    String s => double.tryParse(
      s.replaceAll(',', ''),
    )?.let((d) => (d * 100).round()),
    _ => null,
  };

  static DateTime? _date(Object? value) {
    if (value is! String || value.isEmpty) return null;
    final parsed = DateTime.tryParse(value);
    if (parsed == null) {
      throw _ToolError('Dates must be yyyy-MM-dd; "$value" is not one.');
    }
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  /// A time of day as "HH:mm" or "H:mm", or null when none was given.
  static ({int hour, int minute})? _time(Object? value) {
    if (value is! String) return null;
    final m = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(value.trim());
    if (m == null) return null;
    final hour = int.parse(m.group(1)!);
    final minute = int.parse(m.group(2)!);
    if (hour > 23 || minute > 59) return null;
    return (hour: hour, minute: minute);
  }

  static String _time5(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  static DateTime _endOf(DateTime day) =>
      DateTime(day.year, day.month, day.day + 1);

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String _date8(DateTime d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  static String _money(int cents, String currency) =>
      '${(cents / 100).toStringAsFixed(2)} $currency'.trim();

  static double _round(double v) => (v * 100).round() / 100;

  static String _error(String message) =>
      jsonEncode({'status': 'error', 'error': message});
}

class _ToolError implements Exception {
  final String message;
  _ToolError(this.message);
}

extension<T> on T {
  R let<R>(R Function(T) f) => f(this);
}
