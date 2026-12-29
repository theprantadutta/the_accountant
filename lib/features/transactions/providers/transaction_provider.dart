import 'dart:async';
import 'package:the_accountant/features/budgets/providers/budget_notification_provider.dart';
import 'package:the_accountant/core/services/review_prompt_service.dart';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:the_accountant/core/domain/transaction_policy.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'package:the_accountant/core/services/wallet_balance_service.dart';
import 'package:the_accountant/features/transactions/services/transfer_service.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart' as db;
import 'package:the_accountant/data/datasources/local/app_database.dart'
    show AppDatabase, TransactionsCompanion, SyncStatus, SystemCategories;
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/data/models/transaction.dart'
    show TransactionSpecialType, TransactionType;
import 'package:the_accountant/core/services/reminder_scheduler_service.dart';
import 'package:the_accountant/features/ai/services/category_assignment_service.dart';
import 'package:the_accountant/features/settings/providers/notification_preferences_provider.dart';
import 'package:the_accountant/core/services/notification_service.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart';
import 'package:the_accountant/features/dashboard/providers/financial_data_provider.dart';
import 'package:the_accountant/features/reports/providers/reports_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:the_accountant/l10n/app_l10n.dart';

/// Sentinel for tri-state optional args in [TransactionNotifier.updateTransaction]:
/// pass a value to SET, pass null to CLEAR, or omit to KEEP the existing value.
const Object _unchanged = Object();

/// ViewModel class for displaying transactions in UI
/// Uses isIncome boolean instead of deprecated type string
class TransactionViewModel {
  final String id;
  final int amount; // integer minor units / cents
  final bool isIncome;
  final String title;
  final String category;
  final String categoryId;
  final String walletId;
  final DateTime date;
  final String notes;
  final String? paymentMethodId;

  TransactionViewModel({
    required this.id,
    required this.amount,
    required this.isIncome,
    required this.title,
    required this.category,
    required this.categoryId,
    required this.walletId,
    required this.date,
    required this.notes,
    this.paymentMethodId,
  });

  /// Helper to get display type string for UI
  String get displayType => isIncome ? 'income' : 'expense';
}

/// @deprecated - Use TransactionViewModel instead
/// Kept for backward compatibility with existing code
class Transaction {
  final String id;
  final int amount; // integer minor units / cents
  final String type;
  final String category;
  final String categoryId;
  final String walletId;
  final DateTime date;
  final String title;
  final String notes;
  final String paymentMethod;
  final bool isRecurring;
  final String? recurrencePattern;

  /// How the row came to exist: a plain entry, one leg of a transfer, or a
  /// generated recurrence occurrence.
  ///
  /// [type] only ever says "income" or "expense", because it is derived from
  /// the direction the money moved. That is not enough to tell a purchase from
  /// the outgoing half of a transfer between your own wallets, and screens that
  /// could not tell were counting internal movements as spending. Carry the
  /// real kind so callers can ask [TransactionPolicy] instead of guessing.
  final String transactionType;

  /// Whether the money has actually moved. See [TransactionPolicy].
  final bool isPaid;

  /// Upcoming, subscription, repetitive, credit, debt, or none.
  final TransactionSpecialType specialType;

  /// Set when the user chose to skip this occurrence rather than pay it.
  final bool skipPaid;

  /// Of a loan, how much has been repaid so far, in cents.
  final int paidAmount;

  /// The budget and goal this row was attached to, when it was.
  final String? budgetId;
  final String? objectiveId;

  /// The loan this row repays, when it is a repayment.
  final String? settlesTransactionId;

  /// The other leg, when this row is one half of a transfer.
  final String? pairedTransactionId;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.category,
    required this.categoryId,
    required this.walletId,
    required this.date,
    required this.title,
    required this.notes,
    required this.paymentMethod,
    this.isRecurring = false,
    this.recurrencePattern,
    this.transactionType = 'regular',
    this.isPaid = true,
    this.specialType = TransactionSpecialType.none,
    this.skipPaid = false,
    this.paidAmount = 0,
    this.budgetId,
    this.objectiveId,
    this.settlesTransactionId,
    this.pairedTransactionId,
  });

  /// Whether this row is one leg of a wallet-to-wallet transfer.
  bool get isTransferLeg => transactionType == TransactionPolicy.transferType;

  /// Whether this row is earned or spent money, by the same rule as every
  /// report and budget. Rows in this list are always live.
  bool get countsInAnalytics => TransactionPolicy.countsInAnalyticsOf(
    live: true,
    isPaid: isPaid,
    specialType: specialType,
    kind: TransactionType.fromStorage(transactionType),
    settlesTransactionId: settlesTransactionId,
  );

  /// Convert to new TransactionViewModel
  TransactionViewModel toViewModel() => TransactionViewModel(
    id: id,
    amount: amount,
    isIncome: type == 'income',
    title: title,
    category: category,
    categoryId: categoryId,
    walletId: walletId,
    date: date,
    notes: notes,
    paymentMethodId: null,
  );
}

class TransactionState {
  final List<Transaction> transactions;
  final bool isLoading;
  final String? errorMessage;

  TransactionState({
    required this.transactions,
    required this.isLoading,
    this.errorMessage,
  });

  TransactionState copyWith({
    List<Transaction>? transactions,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class TransactionNotifier extends StateNotifier<TransactionState> {
  final AppDatabase _db;
  final WalletBalanceService _walletBalanceService;
  final Ref _ref;
  final CategoryAssignmentService _categoryAssignmentService;

  TransactionNotifier(this._db, this._ref, SettingsState settings)
    : _walletBalanceService = WalletBalanceService(_db),
      _categoryAssignmentService = CategoryAssignmentService(),
      super(TransactionState(transactions: [], isLoading: false)) {
    loadTransactions();
  }

  /// Build the UI model from a row of the transaction/category join.
  ///
  /// One function so the whole-table read and the single-row refresh below
  /// cannot drift apart in what they produce.
  static Transaction _fromJoinedRow(Map<String, dynamic> result) {
    final t = result['transaction'] as db.Transaction;
    return Transaction(
      id: t.id,
      amount: t.amount,
      // Use isIncome to determine type (new approach)
      type: t.isIncome ? 'income' : 'expense',
      category: result['categoryName'] as String, // Resolved from the JOIN
      categoryId: t.categoryId ?? '',
      walletId: t.walletId,
      date: t.date,
      title: t.title,
      notes: t.notes ?? '',
      paymentMethod: t.paymentMethodId ?? '',
      isRecurring: false, // Deprecated - use RecurringConfigs
      recurrencePattern: null, // Deprecated - use RecurringConfigs
      transactionType: t.transactionType,
      isPaid: t.isPaid,
      specialType: t.specialType ?? TransactionSpecialType.none,
      skipPaid: t.skipPaid,
      paidAmount: t.paidAmount,
      budgetId: t.budgetId,
      objectiveId: t.objectiveId,
      settlesTransactionId: t.settlesTransactionId,
      pairedTransactionId: t.pairedTransactionId,
    );
  }

  /// Put one transaction into the list without re-reading the table.
  ///
  /// Recording a transaction used to run the whole join again and rebuild every
  /// row, so the cost of adding one grew with how many the user already had.
  /// This reads the single row that changed and splices it in.
  ///
  /// Only for operations that touch exactly one row. A transfer moves two legs
  /// and possibly a fee, and a cascade delete takes a family with it; those
  /// still reload, because nothing here would know what else moved.
  Future<void> _refreshOne(String id) async {
    final row = await _db.getTransactionWithCategoryName(id);

    // Gone, or soft-deleted. Dropping it is the same answer a reload gives.
    if (row == null) {
      _removeOne(id);
      return;
    }

    final updated = _fromJoinedRow(row);
    final next = state.transactions.where((t) => t.id != id).toList();

    // The list is ordered by date descending, as the query orders it. Inserting
    // at the first row that is not newer keeps that order and leaves the
    // relative order of everything else alone.
    final at = next.indexWhere((t) => !t.date.isAfter(updated.date));
    next.insert(at == -1 ? next.length : at, updated);

    state = state.copyWith(transactions: next, isLoading: false);
  }

  /// Drop one transaction from the list without re-reading the table.
  void _removeOne(String id) {
    state = state.copyWith(
      transactions: state.transactions.where((t) => t.id != id).toList(),
      isLoading: false,
    );
  }

  Future<void> loadTransactions({bool silent = false}) async {
    if (!silent) state = state.copyWith(isLoading: true);
    try {
      // Use JOIN query to get transactions with category names
      final dbResults = await _db.getAllTransactionsWithCategoryName();
      final transactions = dbResults.map(_fromJoinedRow).toList();

      state = state.copyWith(transactions: transactions, isLoading: false);
    } catch (e) {
      if (mounted) {
        if (!silent) {
          state = state.copyWith(
            isLoading: false,
            errorMessage: appL10n.txnLoadFailed('$e'),
          );
        }
      }
    }
  }

  /// Add a new transaction
  /// [isIncome] - true for income, false for expense
  /// [type] - @deprecated, use isIncome instead. Kept for backward compatibility.
  Future<void> addTransaction({
    required int amount, // integer minor units / cents
    String? type, // @deprecated - use isIncome instead
    bool? isIncome, // New: use this instead of type
    required String category,
    required String categoryId,
    required String walletId,
    required DateTime date,
    required String notes,
    String? title,
    String? paymentMethodId,
    String? paymentMethod, // @deprecated - use paymentMethodId
    bool isRecurring = false, // @deprecated - use RecurringConfigs
    String? recurrencePattern, // @deprecated - use RecurringConfigs
  }) async {
    state = state.copyWith(isLoading: true);

    try {
      // Determine isIncome: prefer explicit isIncome, fallback to type parsing
      final bool transactionIsIncome = isIncome ?? (type == 'income');

      // Use AI to automatically assign category if none is provided or if it's the default "Other"
      String finalCategoryId = categoryId;

      // Only use AI assignment if we have notes and the category is "Other" or empty
      if (notes.isNotEmpty && (category.isEmpty || category == 'Other')) {
        final suggestedCategory = _categoryAssignmentService.assignCategory(
          notes,
        );
        if (suggestedCategory != 'Other') {
          finalCategoryId = suggestedCategory; // Using name as ID for demo
        }
      }

      final now = DateTime.now();
      final newId = const Uuid().v4();
      final newTransaction = TransactionsCompanion(
        id: Value(newId),
        amount: Value(amount),
        isIncome: Value(transactionIsIncome), // Use isIncome field
        title: Value(title ?? ''),
        categoryId: Value(finalCategoryId),
        walletId: Value(walletId),
        date: Value(date),
        notes: Value(notes),
        paymentMethodId: Value(paymentMethodId ?? paymentMethod),
        syncStatus: const Value(SyncStatus.pendingCreate),
        createdAt: Value(now),
        updatedAt: Value(now),
      );

      await _db.addTransaction(newTransaction);

      // Keep the wallet balance in step with the insert. This path used to skip
      // the balance entirely — unlike [addTransactionFull] — so anything routed
      // through it left the wallet under- or over-stated until the next full
      // recalculation.
      await _walletBalanceService.updateWalletBalance(walletId);
      await _ref.read(walletProvider.notifier).loadWallets();

      // One row changed, so read back one row.
      await _refreshOne(newId);

      // Refresh dashboard and reports data for real-time updates
      _ref.read(financialDataProvider.notifier).refreshData();
      _ref.read(reportsProvider.notifier).loadReportsData();
      unawaited(_ref.read(budgetWatcherProvider).spendingChanged());
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.txnAddFailed,
      );
    }
  }

  /// Add a new transaction with every option.
  /// This method supports all new fields including special types,
  /// budget/objective assignment, and proper date+time handling.
  Future<String?> addTransactionFull({
    required int amount, // integer minor units / cents
    required bool isIncome,
    required String categoryId,
    required String walletId,
    required DateTime dateTime, // Includes both date AND time
    String? title,
    String? notes,
    String? paymentMethodId,
    TransactionSpecialType specialType = TransactionSpecialType.none,
    bool isPaid = true,
    DateTime? originalDueDate,
    String? budgetId,
    String? objectiveId,
    String? recurringConfigId,
  }) async {
    state = state.copyWith(isLoading: true);

    try {
      final id = const Uuid().v4();
      final now = DateTime.now();

      // Determine paid status based on special type
      final effectiveIsPaid =
          specialType == TransactionSpecialType.none ||
              specialType == TransactionSpecialType.repetitive ||
              specialType == TransactionSpecialType.subscription
          ? true // Regular, repetitive, and subscription are always paid
          : isPaid; // Others (upcoming, credit, debt) can be unpaid

      final newTransaction = TransactionsCompanion(
        id: Value(id),
        amount: Value(amount),
        isIncome: Value(isIncome),
        title: Value(title ?? ''),
        notes: Value(notes),
        date: Value(dateTime), // Preserves full date+time
        categoryId: Value(categoryId),
        walletId: Value(walletId),
        paymentMethodId: Value(paymentMethodId),
        transactionType: Value('regular'),
        specialType: Value(specialType),
        isPaid: Value(effectiveIsPaid),
        originalDueDate: Value(originalDueDate),
        budgetId: Value(budgetId),
        objectiveId: Value(objectiveId),
        recurringConfigId: Value(recurringConfigId),
        syncStatus: const Value(SyncStatus.pendingCreate),
        createdAt: Value(now),
        updatedAt: Value(now),
      );

      await _db.addTransaction(newTransaction);

      // Credit/debt always affect balance (money has already moved)
      // Upcoming only affects balance when paid
      final shouldUpdateBalance =
          specialType == TransactionSpecialType.credit ||
          specialType == TransactionSpecialType.debt ||
          effectiveIsPaid;

      if (shouldUpdateBalance) {
        // Recomputed from the account's transactions rather than nudged by the
        // amount just written. A blind delta cannot tell whether it has already
        // been applied, so any path that ran twice, or not at all, left the
        // balance quietly wrong.
        await _walletBalanceService.updateWalletBalance(walletId);

        // Refresh wallet provider to reflect new balance (await to ensure state is updated)
        await _ref.read(walletProvider.notifier).loadWallets();
      }

      // One row changed, so read back one row.
      await _refreshOne(id);

      AnalyticsService().logTransactionCreate();
      // Not awaited: the store sheet, when due, appears after the save.
      unawaited(ReviewPromptService().onTransactionRecorded());

      // Refresh dashboard and reports data for real-time updates
      _ref.read(financialDataProvider.notifier).refreshData();
      _ref.read(reportsProvider.notifier).loadReportsData();
      unawaited(_ref.read(budgetWatcherProvider).spendingChanged());

      // Schedule a due-date reminder for applicable special types.
      // Subscription and repetitive types are excluded — their recurring config
      // handles future notifications via the periodic background task.
      // A loan is reminded about only when it has a date to be repaid by.
      if (specialType == TransactionSpecialType.upcoming ||
          (originalDueDate != null &&
              (specialType == TransactionSpecialType.credit ||
                  specialType == TransactionSpecialType.debt))) {
        final reminderType = switch (specialType) {
          TransactionSpecialType.credit => 'credit',
          TransactionSpecialType.debt => 'debt',
          _ => 'upcoming',
        };
        try {
          await ReminderSchedulerService().scheduleReminder(
            transactionId: id,
            title: title ?? '',
            amount:
                amount / 100.0, // reminder service works in major-unit dollars
            type: reminderType,
            dueDate: originalDueDate ?? dateTime,
          );
        } catch (_) {
          // Non-critical — don't fail the transaction
        }
      }

      // Check for large transaction alert
      try {
        final notifPrefs = _ref.read(notificationPreferencesProvider);
        // Threshold is a user preference expressed in major-unit dollars.
        if (notifPrefs.largeTransactionAlertsEnabled &&
            amount / 100.0 >= notifPrefs.largeTransactionThreshold) {
          await NotificationService().showLargeTransactionNotification(
            amount / 100.0,
            title ?? '',
            isIncome,
          );
        }
      } catch (_) {
        // Non-critical — don't fail the transaction
      }

      return id; // Return the new transaction ID
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.txnAddFailedWithError('$e'),
      );
      return null;
    }
  }

  /// Update an existing transaction
  /// [isIncome] - true for income, false for expense
  /// [type] - @deprecated, use isIncome instead. Kept for backward compatibility.
  Future<void> updateTransaction({
    required String id,
    int? amount, // integer minor units / cents
    String? type, // @deprecated - use isIncome instead
    bool? isIncome, // New: use this instead of type
    String? title,
    String? categoryId,
    String? walletId,
    DateTime? date,
    String? notes,
    Object? paymentMethodId =
        _unchanged, // set (String) / clear (null) / keep (omit)
    String? paymentMethod, // @deprecated - use paymentMethodId
    TransactionSpecialType? specialType, // null = keep existing
    bool? isPaid, // null = keep existing
    DateTime? originalDueDate, // null = keep existing
    Object? budgetId = _unchanged, // set / clear / keep
    Object? objectiveId = _unchanged, // set / clear / keep
    bool? isRecurring, // @deprecated
    String? recurrencePattern, // @deprecated
  }) async {
    state = state.copyWith(isLoading: true);

    try {
      final existing = await _db.findTransactionById(id);
      if (existing == null) {
        throw Exception(appL10n.txnNotFound);
      }

      // Transfers must go through the paired update so both legs stay
      // reciprocal, equal, and opposite. Editing one row here would desync the
      // pair; delegate instead of silently corrupting it.
      if (TransactionPolicy.isTransfer(existing)) {
        await updateTransfer(
          id: id,
          amount: amount,
          title: title,
          walletId: walletId,
          date: date,
          notes: notes,
        );
        return;
      }

      // Determine isIncome: prefer explicit isIncome, then type, then existing
      bool? transactionIsIncome;
      if (isIncome != null) {
        transactionIsIncome = isIncome;
      } else if (type != null) {
        transactionIsIncome = type == 'income';
      }

      // Resolve the editable special/assignment fields. The sentinel default lets a
      // caller SET (value), CLEAR (null), or KEEP (omit) each nullable assignment
      // field; specialType/isPaid/originalDueDate use null to mean "keep".
      final newSpecialType =
          specialType ?? existing.specialType ?? TransactionSpecialType.none;
      // Regular/subscription/repetitive are always paid; only upcoming/credit/debt
      // can be unpaid (mirrors addTransactionFull). The exception is a payment
      // whose schedule asks first: it is waiting to be confirmed, and editing it
      // must not count money that has not moved.
      final isAwaitingConfirmation =
          !existing.isPaid &&
          existing.transactionType == TransactionPolicy.recurringInstanceType &&
          newSpecialType == existing.specialType;
      final effectiveIsPaid =
          !isAwaitingConfirmation &&
              (newSpecialType == TransactionSpecialType.none ||
                  newSpecialType == TransactionSpecialType.repetitive ||
                  newSpecialType == TransactionSpecialType.subscription)
          ? true
          : (isPaid ?? existing.isPaid);
      final newOriginalDueDate = originalDueDate ?? existing.originalDueDate;
      final resolvedBudgetId = identical(budgetId, _unchanged)
          ? existing.budgetId
          : budgetId as String?;
      final resolvedObjectiveId = identical(objectiveId, _unchanged)
          ? existing.objectiveId
          : objectiveId as String?;
      final resolvedPaymentMethodId = identical(paymentMethodId, _unchanged)
          ? (paymentMethod ?? existing.paymentMethodId)
          : paymentMethodId as String?;

      // Preserve remaining fields from the existing transaction (replace() needs all
      // columns); only the fields above are editable here.
      final updatedTransaction = TransactionsCompanion(
        id: Value(id),
        amount: Value(amount ?? existing.amount),
        isIncome: Value(transactionIsIncome ?? existing.isIncome),
        title: Value(title ?? existing.title),
        categoryId: Value(categoryId ?? existing.categoryId),
        walletId: Value(walletId ?? existing.walletId),
        date: Value(date ?? existing.date),
        notes: Value(notes ?? existing.notes),
        paymentMethodId: Value(resolvedPaymentMethodId),
        transactionType: Value(existing.transactionType),
        specialType: Value(newSpecialType),
        isPaid: Value(effectiveIsPaid),
        originalDueDate: Value(newOriginalDueDate),
        skipPaid: Value(existing.skipPaid),
        budgetId: Value(resolvedBudgetId),
        objectiveId: Value(resolvedObjectiveId),
        recurringConfigId: Value(existing.recurringConfigId),
        pairedTransactionId: Value(existing.pairedTransactionId),
        receiptImageUrl: Value(existing.receiptImageUrl),
        serverId: Value(existing.serverId),
        syncStatus: Value(SyncStatus.pendingUpdate),
        deletedAt: Value(existing.deletedAt),
        createdAt: Value(existing.createdAt),
        updatedAt: Value(DateTime.now()),
      );

      await _db.updateTransaction(updatedTransaction);

      // Recompute the affected wallet balance(s) from scratch. This is idempotent and
      // stays correct no matter which flags changed (amount, wallet, isIncome, paid
      // status, or special type) — unlike an incremental reverse/apply, which silently
      // breaks the moment isPaid/specialType change on edit.
      final oldWalletId = existing.walletId;
      final newWalletId = walletId ?? existing.walletId;
      await _walletBalanceService.updateWalletBalance(oldWalletId);
      if (newWalletId != oldWalletId) {
        await _walletBalanceService.updateWalletBalance(newWalletId);
      }

      // Refresh wallet provider to reflect new balance
      await _ref.read(walletProvider.notifier).loadWallets();

      // Reschedule (or cancel) the due-date reminder based on the new state. Always
      // cancel first so a change to a non-reminder type (e.g. -> none) clears it.
      try {
        await ReminderSchedulerService().cancelReminder(id);
        if (newSpecialType == TransactionSpecialType.upcoming ||
            (newOriginalDueDate != null &&
                (newSpecialType == TransactionSpecialType.credit ||
                    newSpecialType == TransactionSpecialType.debt))) {
          final reminderType = switch (newSpecialType) {
            TransactionSpecialType.credit => 'credit',
            TransactionSpecialType.debt => 'debt',
            _ => 'upcoming',
          };
          await ReminderSchedulerService().scheduleReminder(
            transactionId: id,
            title: title ?? existing.title,
            amount: (amount ?? existing.amount) / 100.0,
            type: reminderType,
            dueDate: newOriginalDueDate ?? (date ?? existing.date),
          );
        }
      } catch (_) {
        // Non-critical — don't fail the update
      }

      // One row changed, so read back one row.
      await _refreshOne(id);

      AnalyticsService().logTransactionUpdate();

      // Refresh dashboard and reports data for real-time updates
      _ref.read(financialDataProvider.notifier).refreshData();
      _ref.read(reportsProvider.notifier).loadReportsData();
      unawaited(_ref.read(budgetWatcherProvider).spendingChanged());
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.txnUpdateFailed,
      );
    }
  }

  /// Update a transfer through the paired operation.
  ///
  /// [walletId] refers to the wallet of the leg identified by [id]; it is mapped
  /// onto the source or destination side depending on which leg that is, so a
  /// caller holding a single row (a list item, the editor) never has to know
  /// about the pair's internal structure. [sourceWalletId] /
  /// [destinationWalletId] let a transfer-aware caller set both sides directly.
  Future<void> updateTransfer({
    required String id,
    int? amount,
    String? title,
    String? walletId,
    DateTime? date,
    String? notes,
    String? sourceWalletId,
    String? destinationWalletId,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final existing = await _db.findTransactionById(id);
      if (existing == null) {
        throw Exception(appL10n.txnNotFound);
      }
      if (!TransactionPolicy.isTransfer(existing)) {
        throw Exception(appL10n.txnNotATransfer(id));
      }

      // `walletId` describes THIS leg: an incoming leg is the destination, an
      // outgoing leg is the source.
      final resolvedSource =
          sourceWalletId ?? (existing.isIncome ? null : walletId);
      final resolvedDestination =
          destinationWalletId ?? (existing.isIncome ? walletId : null);

      await TransferService(_db).updateTransfer(
        transactionId: id,
        amount: amount,
        date: date,
        notes: notes,
        title: title,
        sourceWalletId: resolvedSource,
        destinationWalletId: resolvedDestination,
      );

      await _ref.read(walletProvider.notifier).loadWallets();
      await loadTransactions();
      AnalyticsService().logTransactionUpdate();
      _ref.read(financialDataProvider.notifier).refreshData();
      _ref.read(reportsProvider.notifier).loadReportsData();
      unawaited(_ref.read(budgetWatcherProvider).spendingChanged());
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.txnUpdateTransferFailed('$e'),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Acting on several transactions at once
  // ---------------------------------------------------------------------------
  //
  // Every one of these routes through the single-row operation rather than
  // writing rows directly. A transfer is one domain object stored as two rows,
  // a loan carries a repayment total, and a recurrence has a config behind it;
  // a bulk path that wrote rows itself would have to know all of that, and
  // would fall behind the moment any of it changed. Looping is slower and
  // correct, which is the right trade for something a person triggers by hand.
  //
  // The list is reloaded once at the end instead of after each row, so a
  // hundred-row selection does not redraw a hundred times.

  /// Delete every transaction in [ids].
  ///
  /// Returns how many were removed. Transfers take their partner and any fee
  /// with them, so the count can exceed the number of rows the user selected.
  Future<int> deleteMany(Iterable<String> ids) async {
    return _bulk(ids, (id) => _deleteOne(id));
  }

  /// Move every transaction in [ids] to [categoryId].
  Future<int> setCategoryForMany(
    Iterable<String> ids,
    String categoryId,
  ) async {
    return _bulk(ids, (id) async {
      await updateTransaction(id: id, categoryId: categoryId);
      return true;
    });
  }

  /// Move every transaction in [ids] to [walletId].
  ///
  /// Transfer legs are skipped: moving one leg to the account the other leg is
  /// already on would make a transfer that goes nowhere, and silently changing
  /// both legs is not what the user asked for either.
  ///
  /// A row held in a different currency from [walletId] is skipped too. An
  /// amount is a number of minor units of whatever its account is held in, so
  /// re-filing a $100 expense under a taka account silently turned it into 100
  /// taka — and the balance recalculation then applied that wrong figure
  /// faithfully. Converting instead is not an option here: the amount is what
  /// the user recorded, and a bulk move is not the place to restate it.
  Future<int> setWalletForMany(Iterable<String> ids, String walletId) async {
    final destination = await _db.findWalletById(walletId);
    if (destination == null) return 0;

    return _bulk(ids, (id) async {
      final row = await _db.findTransactionById(id);
      if (row == null || TransactionPolicy.isTransfer(row)) return false;

      final source = await _db.findWalletById(row.walletId);
      if (source != null && source.currency != destination.currency) {
        return false;
      }

      await updateTransaction(id: id, walletId: walletId);
      return true;
    });
  }

  /// Where the rows in [ids] could be moved to.
  ///
  /// The picker used to offer every account and forward only an id, so moving a
  /// dollar expense to a taka account reinterpreted the amount rather than
  /// converting it. Only accounts in the currency the selection already sits in
  /// are offered, and a selection spanning currencies is offered nothing —
  /// there is no single right answer to give it.
  Future<BulkWalletTargets> accountsForMoving(Iterable<String> ids) async {
    final currencies = <String>{};
    for (final id in ids) {
      final row = await _db.findTransactionById(id);
      if (row == null || TransactionPolicy.isTransfer(row)) continue;
      final wallet = await _db.findWalletById(row.walletId);
      if (wallet != null) currencies.add(wallet.currency);
    }

    if (currencies.length > 1) {
      return const BulkWalletTargets(wallets: [], spansCurrencies: true);
    }

    final all = await _db.getAllWallets();
    if (currencies.isEmpty) {
      return BulkWalletTargets(wallets: all, spansCurrencies: false);
    }

    final currency = currencies.single;
    return BulkWalletTargets(
      wallets: all.where((w) => w.currency == currency).toList(),
      spansCurrencies: false,
      currency: currency,
    );
  }

  /// Re-date every transaction in [ids].
  Future<int> setDateForMany(Iterable<String> ids, DateTime date) async {
    return _bulk(ids, (id) async {
      await updateTransaction(id: id, date: date);
      return true;
    });
  }

  /// Mark every unpaid transaction in [ids] as paid.
  ///
  /// Settling a backlog is the user's choice, not an automatic pass on launch.
  /// Rows that are already paid
  /// are left alone rather than re-dated.
  Future<int> markManyPaid(Iterable<String> ids) async {
    return _bulk(ids, (id) async {
      final row = await _db.findTransactionById(id);
      if (row == null || row.isPaid) return false;
      await _db.markTransactionAsPaid(id);
      final wallet = await _db.findWalletById(row.walletId);
      if (wallet != null) {
        await _walletBalanceService.updateWalletBalance(row.walletId);
      }
      return true;
    });
  }

  /// Whether [row] can be re-filed as a balance correction: an ordinary
  /// income or expense. A transfer leg, a loan or its repayment, and a row
  /// that already is a correction each mean something of their own.
  static bool canMarkAsCorrection(db.Transaction row) =>
      TransactionPolicy.kindOf(row) == TransactionType.regular &&
      !TransactionPolicy.isCreditOrDebt(row) &&
      !TransactionPolicy.isSettlement(row);

  /// File [id] as a balance correction.
  ///
  /// For a row that recorded money that was neither earned nor spent, a card's
  /// limit going up being the usual one. The amount stays where it is, so the
  /// balance does not move; the row just stops counting as income or spending.
  /// The correction category is hidden from the pickers, which is why this is
  /// its own action rather than a category change.
  Future<bool> markAsCorrection(String id) async {
    final changed = await _bulk([id], (id) async {
      final row = await _db.findTransactionById(id);
      if (row == null || !canMarkAsCorrection(row)) return false;
      final categoryId = await _db.requireSystemCategoryId(
        SystemCategories.balanceCorrectionKey,
      );
      await _db.updateTransaction(
        TransactionsCompanion(
          id: Value(id),
          categoryId: Value(categoryId),
          transactionType: Value(TransactionPolicy.adjustmentType),
          syncStatus: const Value(SyncStatus.pendingUpdate),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return true;
    });
    return changed > 0;
  }

  /// Copy every transaction in [ids], dated [date] or their own date.
  ///
  /// Transfer legs are skipped: half a transfer is not a transaction anyone
  /// meant to create, and copying both legs would need the pair rebuilt rather
  /// than the rows duplicated.
  Future<int> duplicateMany(Iterable<String> ids, {DateTime? date}) async {
    return _bulk(
      ids,
      (id) async => await _duplicateOne(id, date: date) != null,
    );
  }

  /// Copy one transaction. Returns the new id, or null when it was skipped.
  Future<String?> duplicateTransaction(String id, {DateTime? date}) async {
    final created = await _duplicateOne(id, date: date, reload: true);
    return created;
  }

  Future<bool> _deleteOne(String id) async {
    // A row that is not there has nothing to delete, and counting it would
    // report more removed than there were.
    if (await _db.findTransactionById(id) == null) return false;
    await deleteTransaction(id);
    return true;
  }

  Future<String?> _duplicateOne(
    String id, {
    DateTime? date,
    bool reload = false,
  }) async {
    final row = await _db.findTransactionById(id);
    if (row == null || TransactionPolicy.isTransfer(row)) return null;

    final newId = const Uuid().v4();
    final now = DateTime.now();

    await _db.addTransaction(
      TransactionsCompanion.insert(
        id: newId,
        amount: row.amount,
        title: Value(row.title),
        notes: Value(row.notes),
        date: date ?? row.date,
        isIncome: Value(row.isIncome),
        categoryId: Value(row.categoryId),
        walletId: row.walletId,
        paymentMethodId: Value(row.paymentMethodId),
        specialType: Value(row.specialType),
        isPaid: Value(row.isPaid),
        budgetId: Value(row.budgetId),
        objectiveId: Value(row.objectiveId),
        // Deliberately not copied: the paired id and fee link belong to one
        // transfer, the occurrence key is unique per recurrence and would
        // collide, and a copy has repaid nothing yet.
        syncStatus: const Value(SyncStatus.pendingCreate),
        createdAt: Value(now),
        updatedAt: Value(now),
      ),
    );

    if (TransactionPolicy.affectsWalletBalance(row)) {
      await _walletBalanceService.updateWalletBalance(row.walletId);
    }

    if (reload) await loadTransactions(silent: true);
    return newId;
  }

  /// Run [action] over [ids], counting the ones that reported a change.
  ///
  /// The action returns whether it did anything, so a row deliberately skipped
  /// -- a transfer leg that must not move accounts, a row already paid -- is
  /// not counted as changed.
  Future<int> _bulk(
    Iterable<String> ids,
    Future<bool> Function(String id) action,
  ) async {
    var changed = 0;
    for (final id in ids) {
      try {
        if (await action(id)) changed++;
      } catch (_) {
        // One bad row must not abandon the rest of the selection. The count
        // reported back is what actually happened.
      }
    }
    await loadTransactions(silent: true);
    return changed;
  }

  Future<void> deleteTransaction(String id) async {
    state = state.copyWith(isLoading: true);

    try {
      // Cancel any scheduled reminder for this transaction
      try {
        await ReminderSchedulerService().cancelReminder(id);
      } catch (_) {}

      final transaction = await _db.findTransactionById(id);

      // A transfer is one domain object stored as two rows. Deleting a single
      // row here would leave an orphan leg and a wrong balance on the partner's
      // wallet, so every generic delete route delegates to the paired
      // operation, which tombstones both legs and recomputes both wallets in
      // one database transaction.
      if (transaction != null && TransactionPolicy.isTransfer(transaction)) {
        await TransferService(_db).deleteTransfer(id);
        await _ref.read(walletProvider.notifier).loadWallets();
        AnalyticsService().logTransactionDelete();
        await loadTransactions();
        _ref.read(financialDataProvider.notifier).refreshData();
        _ref.read(reportsProvider.notifier).loadReportsData();
        unawaited(_ref.read(budgetWatcherProvider).spendingChanged());
        return;
      }

      // Soft-delete (sets deletedAt + pendingDelete) so the deletion is pushed to the
      // server on the next sync. A hard delete would never propagate and the row could
      // resurrect on a full pull.
      // A foreign-currency entry's fee goes with it (see softDeleteTransaction),
      // and may have been charged to another wallet.
      final fee = await _db.findFeeForTransfer(id);
      await _db.softDeleteTransaction(id);
      if (fee != null) {
        await _walletBalanceService.updateWalletBalance(fee.walletId);
        _removeOne(fee.id);
      }

      // Recompute the wallet from its surviving transactions rather than
      // reversing a hand-rolled delta. The old code only reversed when
      // `isPaid` was true, which silently skipped credit/debt rows that are
      // realized while unpaid — deleting one of those left the wallet balance
      // permanently wrong. Recomputation uses the same TransactionPolicy
      // predicate that creation used, so create and delete can never disagree.
      if (transaction != null) {
        await _walletBalanceService.updateWalletBalance(transaction.walletId);
        await _ref.read(walletProvider.notifier).loadWallets();
      }

      AnalyticsService().logTransactionDelete();

      // One row went; the transfer case returned above, taking both legs and
      // a full reload with it.
      _removeOne(id);

      // Refresh dashboard and reports data for real-time updates
      _ref.read(financialDataProvider.notifier).refreshData();
      _ref.read(reportsProvider.notifier).loadReportsData();
      unawaited(_ref.read(budgetWatcherProvider).spendingChanged());
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: appL10n.txnDeleteFailed,
      );
    }
  }

  /// Get the database transaction by ID (for editing)
  Future<db.Transaction?> getDatabaseTransactionById(String id) async {
    return _db.getTransactionById(id);
  }

  List<Transaction> getTransactionsByType(String type) {
    return state.transactions.where((t) => t.type == type).toList();
  }

  List<Transaction> getTransactionsByCategory(String categoryId) {
    return state.transactions.where((t) => t.categoryId == categoryId).toList();
  }

  List<Transaction> getTransactionsByWallet(String walletId) {
    return state.transactions.where((t) => t.walletId == walletId).toList();
  }

  List<Transaction> getTransactionsByDateRange(DateTime start, DateTime end) {
    return state.transactions
        .where((t) => t.date.isAfter(start) && t.date.isBefore(end))
        .toList();
  }

  int getTotalAmountByType(String type) {
    return state.transactions
        .where((t) => t.type == type)
        .fold<int>(0, (sum, t) => sum + t.amount);
  }

  int getWalletBalance(String walletId) {
    return state.transactions.where((t) => t.walletId == walletId).fold<int>(
      0,
      (sum, t) {
        if (t.type == 'income') {
          return sum + t.amount;
        } else {
          return sum - t.amount;
        }
      },
    );
  }

  Map<String, int> getAllWalletBalances() {
    final Map<String, int> balances = {};

    for (var transaction in state.transactions) {
      if (!balances.containsKey(transaction.walletId)) {
        balances[transaction.walletId] = 0;
      }

      if (transaction.type == 'income') {
        balances[transaction.walletId] =
            balances[transaction.walletId]! + transaction.amount;
      } else {
        balances[transaction.walletId] =
            balances[transaction.walletId]! - transaction.amount;
      }
    }

    return balances;
  }

  // Export transactions to CSV format
  Future<String> exportToCSV() async {
    final StringBuffer csv = StringBuffer();

    // Add CSV header
    csv.write(
      'ID,Amount,Type,Category,CategoryID,WalletID,Date,Notes,PaymentMethod,IsRecurring,RecurrencePattern,CreatedAt,UpdatedAt\n',
    );

    // Add transaction data
    for (final transaction in state.transactions) {
      csv.write(
        [
          transaction.id,
          (transaction.amount / 100.0).toStringAsFixed(2),
          transaction.type,
          transaction.category,
          transaction.categoryId,
          transaction.walletId,
          transaction.date.toIso8601String(),
          '"${transaction.notes.replaceAll('"', '""')}"', // Escape quotes in notes
          transaction.paymentMethod,
          transaction.isRecurring.toString(),
          transaction.recurrencePattern ?? '',
          '', // CreatedAt not available in Transaction model
          '', // UpdatedAt not available in Transaction model
        ].join(','),
      );
      csv.write('\n');
    }

    return csv.toString();
  }

  // Export filtered transactions to CSV
  Future<String> exportFilteredToCSV({
    String? type,
    String? categoryId,
    String? walletId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    List<Transaction> filteredTransactions = state.transactions;

    // Apply filters
    if (type != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.type == type)
          .toList();
    }

    if (categoryId != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.categoryId == categoryId)
          .toList();
    }

    if (walletId != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.walletId == walletId)
          .toList();
    }

    if (startDate != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.date.isAfter(startDate))
          .toList();
    }

    if (endDate != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.date.isBefore(endDate))
          .toList();
    }

    final StringBuffer csv = StringBuffer();

    // Add CSV header
    csv.write(
      'ID,Amount,Type,Category,CategoryID,WalletID,Date,Notes,PaymentMethod,IsRecurring,RecurrencePattern\n',
    );

    // Add filtered transaction data
    for (final transaction in filteredTransactions) {
      csv.write(
        [
          transaction.id,
          (transaction.amount / 100.0).toStringAsFixed(2),
          transaction.type,
          transaction.category,
          transaction.categoryId,
          transaction.walletId,
          transaction.date.toIso8601String(),
          '"${transaction.notes.replaceAll('"', '""')}"', // Escape quotes in notes
          transaction.paymentMethod,
          transaction.isRecurring.toString(),
          transaction.recurrencePattern ?? '',
        ].join(','),
      );
      csv.write('\n');
    }

    return csv.toString();
  }

  // Generate PDF report of transactions
  Future<Uint8List> generatePDFReport({
    String? type,
    String? categoryId,
    String? walletId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final pdf = pw.Document();

    // Filter transactions
    List<Transaction> filteredTransactions = state.transactions;

    // Apply filters
    if (type != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.type == type)
          .toList();
    }

    if (categoryId != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.categoryId == categoryId)
          .toList();
    }

    if (walletId != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.walletId == walletId)
          .toList();
    }

    if (startDate != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.date.isAfter(startDate))
          .toList();
    }

    if (endDate != null) {
      filteredTransactions = filteredTransactions
          .where((t) => t.date.isBefore(endDate))
          .toList();
    }

    // Calculate totals (integer minor units / cents)
    int totalIncome = 0;
    int totalExpense = 0;

    for (final transaction in filteredTransactions) {
      if (transaction.type == 'income') {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }
    }

    final netBalance = totalIncome - totalExpense;

    // Add content to PDF
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text(
                  'Financial Report',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Report Generated: ${DateTime.now()}'),
                  if (startDate != null || endDate != null)
                    pw.Text(
                      'Period: ${startDate?.toString().split(' ').first ?? 'Start'} - ${endDate?.toString().split(' ').first ?? 'End'}',
                    ),
                ],
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                children: [
                  pw.Column(
                    children: [
                      pw.Text(
                        'Total Income',
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '\$${(totalIncome / 100.0).toStringAsFixed(2)}',
                        style: pw.TextStyle(
                          fontSize: 18,
                          color: PdfColors.green,
                        ),
                      ),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Text(
                        'Total Expense',
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '\$${(totalExpense / 100.0).toStringAsFixed(2)}',
                        style: pw.TextStyle(fontSize: 18, color: PdfColors.red),
                      ),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Text(
                        'Net Balance',
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '\$${(netBalance / 100.0).toStringAsFixed(2)}',
                        style: pw.TextStyle(
                          fontSize: 18,
                          color: netBalance >= 0
                              ? PdfColors.green
                              : PdfColors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 30),
              pw.Text(
                'Transactions',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.TableHelper.fromTextArray(
                headers: ['Date', 'Type', 'Category', 'Amount', 'Notes'],
                data: filteredTransactions.map((transaction) {
                  return [
                    transaction.date.toString().split(' ').first,
                    transaction.type,
                    transaction.category,
                    '\$${(transaction.amount / 100.0).toStringAsFixed(2)}',
                    transaction.notes,
                  ];
                }).toList(),
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                headerDecoration: pw.BoxDecoration(color: PdfColors.grey300),
                cellAlignment: pw.Alignment.centerLeft,
                cellStyle: pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}

final transactionProvider =
    StateNotifierProvider<TransactionNotifier, TransactionState>((ref) {
      final db = ref.watch(databaseProvider);
      final settings = ref.watch(settingsProvider);
      return TransactionNotifier(db, ref, settings);
    });

/// The accounts a bulk move may offer, and why it might offer none.
class BulkWalletTargets {
  /// Accounts held in the same currency as the selected rows.
  final List<db.Wallet> wallets;

  /// True when the selection spans more than one currency.
  ///
  /// Distinct from an empty list: there is a difference between "nowhere to
  /// move these" and "these do not all mean the same kind of money", and the
  /// user needs to be told which.
  final bool spansCurrencies;

  /// The currency the selection is held in, when they agree on one.
  final String? currency;

  const BulkWalletTargets({
    required this.wallets,
    required this.spansCurrencies,
    this.currency,
  });
}
