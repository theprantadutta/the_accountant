import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/services/currency_service.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/core/themes/app_typography.dart';
import 'package:the_accountant/core/utils/date_formatter.dart';
import 'package:the_accountant/core/utils/number_formatter.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/features/recurring/domain/scheduled_payment.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/features/transactions/providers/upcoming_provider.dart';
import 'package:the_accountant/features/transactions/services/foreign_amount_service.dart';
import 'package:the_accountant/features/transactions/widgets/confirm_payment_dialog.dart';
import 'package:the_accountant/features/wallets/providers/wallet_provider.dart'
    show walletProvider;
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';
import 'package:the_accountant/features/categories/providers/category_provider.dart'
    as cat_provider;
import 'package:the_accountant/shared/widgets/glass_card.dart';
import 'package:the_accountant/shared/widgets/sensitive.dart';

class UpcomingTransactionsScreen extends ConsumerStatefulWidget {
  const UpcomingTransactionsScreen({super.key});

  @override
  ConsumerState<UpcomingTransactionsScreen> createState() =>
      _UpcomingTransactionsScreenState();
}

class _UpcomingTransactionsScreenState
    extends ConsumerState<UpcomingTransactionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(upcomingProvider);

    return Container(
      decoration: const BoxDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(L10n.of(context).txUpcomingOverdue),
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: const BackButtonIcon(),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: CappedBody(
          child: state.isLoading
              ? const SingleChildScrollView(child: ShimmerTransactionList())
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: AnimatedBuilder(
                        animation: _tabController,
                        builder: (context, _) => SunriseSegmented<int>(
                          value: _tabController.index,
                          onChanged: _tabController.animateTo,
                          options: [
                            SegmentOption(
                              0,
                              L10n.of(context).txnUpcomingTab(
                                state.upcomingTransactions.length +
                                    state.scheduled.length,
                              ),
                            ),
                            SegmentOption(
                              1,
                              L10n.of(context).txnOverdueTab(
                                state.overdueTransactions.length +
                                    state.scheduledOverdue.length,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _buildTransactionList(
                            state.upcomingTransactions,
                            state.scheduled,
                            isOverdue: false,
                          ),
                          _buildTransactionList(
                            state.overdueTransactions,
                            state.scheduledOverdue,
                            isOverdue: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildTransactionList(
    List<Transaction> transactions,
    List<ScheduledPayment> scheduled, {
    required bool isOverdue,
  }) {
    if (transactions.isEmpty && scheduled.isEmpty) {
      return _buildEmptyState(isOverdue);
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(upcomingProvider.notifier).refresh(),
      child: ListView(
        padding: AppSpacing.paddingScreen,
        children: [
          if (transactions.isNotEmpty) ...[
            _buildSummaryCard(transactions, isOverdue),
            for (final t in transactions) _buildTransactionCard(t, isOverdue),
          ],
          if (scheduled.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.only(
                top: transactions.isEmpty ? 0 : 12,
                bottom: 4,
              ),
              child: Text(
                L10n.of(context).txnScheduledSection,
                style: AppTypography.titleSmall,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                L10n.of(context).txnScheduledHint,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ),
            for (final p in scheduled) _buildScheduledCard(p, isOverdue),
          ],
        ],
      ),
    );
  }

  /// A repeating payment's next date, before it has been recorded. Nothing to
  /// pay or skip yet: the schedule writes it on the day, and one that asks
  /// first then appears above with those buttons.
  Widget _buildScheduledCard(ScheduledPayment payment, bool isOverdue) {
    final l10n = L10n.of(context);
    final categoryState = ref.watch(cat_provider.categoryProvider);
    final category = categoryState.categories
        .where((c) => c.id == payment.categoryId)
        .firstOrNull;
    final color = _parseColor(category?.colorCode ?? '#999999');
    final df = ref.watch(dateFormatSettingProvider);
    final nf = ref.watch(numberFormatSettingProvider);
    final currencyFormat = AppNumberFormatter.currency(
      CurrencyInfo.getSymbol(
        ref.watch(walletCurrencyProvider(payment.walletId)),
      ),
      nf,
    );

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(
      payment.date.year,
      payment.date.month,
      payment.date.day,
    );
    final days = day.difference(today).inDays;
    final String due;
    final Color dueColor;
    if (isOverdue) {
      due = l10n.txnDaysOverdue(-days);
      dueColor = AppColors.error;
    } else if (days == 0) {
      due = l10n.cardStatusDueToday;
      dueColor = AppColors.warning;
    } else {
      due = l10n.cardStatusDueIn(days);
      dueColor = days == 1 ? AppColors.info : AppColors.textSecondary;
    }
    final details = [
      payment.frequencyText,
      AppDateFormatter.formatDate(payment.date, df),
      if (!payment.autoPay) l10n.subAsksFirst,
    ].join(' · ');

    return Padding(
      key: ValueKey('scheduled_${payment.configId}'),
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: AppSpacing.paddingMd,
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: AppSpacing.borderRadiusMd,
              ),
              child: Icon(Icons.repeat, color: color, size: 22),
            ),
            AppSpacing.gapHMd,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    payment.title.isNotEmpty
                        ? payment.title
                        : (category?.name ?? l10n.txUncategorized),
                    style: AppTypography.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.gapXs,
                  Text(
                    due,
                    style: AppTypography.labelSmall.copyWith(
                      color: dueColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    details,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Text(
              currencyFormat.format(payment.amount / 100.0),
              style: AppTypography.titleMedium.copyWith(
                color: payment.isIncome
                    ? AppColors.success
                    : AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isOverdue) => Center(
    child: EmptyState(
      icon: isOverdue
          ? Symbols.task_alt_rounded
          : Symbols.event_available_rounded,
      title: isOverdue
          ? L10n.of(context).txnNoOverdue
          : L10n.of(context).txnNoUpcoming,
      message: isOverdue
          ? L10n.of(context).txnNoOverdueBody
          : L10n.of(context).txnNoUpcomingBody,
    ),
  );

  Widget _buildSummaryCard(List<Transaction> transactions, bool isOverdue) {
    final total = transactions.fold(0.0, (sum, t) => sum + t.amount / 100.0);
    final nf = ref.watch(numberFormatSettingProvider);
    final currencyFormat = AppNumberFormatter.currency('\$', nf);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        padding: AppSpacing.paddingLg,
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: isOverdue
                    ? LinearGradient(
                        colors: [
                          AppColors.error,
                          AppColors.error.withValues(alpha: 0.7),
                        ],
                      )
                    : AppColors.primaryGradient,
                borderRadius: AppSpacing.borderRadiusMd,
              ),
              child: Icon(
                isOverdue ? Icons.warning_amber : Icons.schedule,
                color: AppColors.textPrimary,
                size: 24,
              ),
            ),
            AppSpacing.gapHLg,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isOverdue
                        ? L10n.of(context).txnTotalOverdue
                        : L10n.of(context).txnTotalUpcoming,
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  AppSpacing.gapXs,
                  Sensitive(
                    child: Text(
                      currencyFormat.format(total),
                      style: AppTypography.headlineMedium.copyWith(
                        color: isOverdue
                            ? AppColors.error
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              L10n.of(context).txnItemsCount(transactions.length),
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionCard(Transaction transaction, bool isOverdue) {
    final categoryState = ref.watch(cat_provider.categoryProvider);
    final category = categoryState.categories.firstWhere(
      (c) => c.id == transaction.categoryId,
      orElse: () => cat_provider.Category(
        id: '',
        name: L10n.of(context).txUncategorized,
        colorCode: '#999999',
        type: 'expense',
        isDefault: false,
      ),
    );

    final df = ref.watch(dateFormatSettingProvider);
    final walletCurrency = ref.watch(
      walletCurrencyProvider(transaction.walletId),
    );
    final nf = ref.watch(numberFormatSettingProvider);
    final currencyFormat = AppNumberFormatter.currency(
      CurrencyInfo.getSymbol(walletCurrency),
      nf,
    );

    final daysUntilDue = transaction.date.difference(DateTime.now()).inDays;
    final isToday = daysUntilDue == 0;
    final isTomorrow = daysUntilDue == 1;

    String dueDateText;
    Color dueDateColor;

    if (isOverdue) {
      final daysOverdue = DateTime.now().difference(transaction.date).inDays;
      dueDateText = L10n.of(context).txnDaysOverdue(daysOverdue);
      dueDateColor = AppColors.error;
    } else if (isToday) {
      dueDateText = L10n.of(context).cardStatusDueToday;
      dueDateColor = AppColors.warning;
    } else if (isTomorrow) {
      dueDateText = L10n.of(context).cardStatusDueIn(1);
      dueDateColor = AppColors.info;
    } else {
      dueDateText = L10n.of(context).cardStatusDueIn(daysUntilDue);
      dueDateColor = AppColors.textSecondary;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: AppSpacing.paddingMd,
        child: Column(
          children: [
            Row(
              children: [
                // Category icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: _parseColor(
                      category.colorCode,
                    ).withValues(alpha: 0.2),
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: Icon(
                    _getCategoryIcon(category.name),
                    color: _parseColor(category.colorCode),
                    size: 22,
                  ),
                ),
                AppSpacing.gapHMd,
                // Transaction info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.title.isNotEmpty
                            ? transaction.title
                            : category.name,
                        style: AppTypography.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppSpacing.gapXs,
                      Row(
                        children: [
                          Icon(
                            isOverdue ? Icons.error_outline : Icons.schedule,
                            size: 14,
                            color: dueDateColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            dueDateText,
                            style: AppTypography.labelSmall.copyWith(
                              color: dueDateColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppDateFormatter.formatDate(transaction.date, df),
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Amount
                Text(
                  currencyFormat.format(transaction.amount / 100.0),
                  style: AppTypography.titleMedium.copyWith(
                    color: transaction.isIncome
                        ? AppColors.success
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            AppSpacing.gapMd,
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      _skipTransaction(transaction);
                    },
                    icon: const Icon(Icons.skip_next, size: 18),
                    label: Text(L10n.of(context).txSkip),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                      side: BorderSide(color: AppColors.glassBorder),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
                AppSpacing.gapHMd,
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      HapticFeedback.mediumImpact();
                      _markAsPaid(transaction);
                    },
                    icon: Icon(Icons.check_circle, size: 18),
                    label: Text(L10n.of(context).txMarkAsPaid2),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: AppColors.onStatus,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Record the payment, at what was actually charged.
  ///
  /// The expected amount is filled in, so a payment that matched is one tap
  /// more than before; one that did not — a card charge in another currency,
  /// a bill that came in higher — is corrected here rather than recorded
  /// wrong and fixed later.
  void _markAsPaid(Transaction transaction) async {
    final suggested = await ForeignAmountService(
      ref.read(databaseProvider),
    ).suggestionFor(transaction);
    if (!mounted) return;
    final confirmed = await showConfirmPaymentDialog(
      context,
      transaction: transaction,
      wallets: ref.read(walletProvider).wallets,
      initialForeign: suggested,
    );
    if (confirmed == null || !mounted) return;

    final changed = confirmed.amount != transaction.amount;
    await ref
        .read(upcomingProvider.notifier)
        .markAsPaid(
          transaction.id,
          amount: changed ? confirmed.amount : null,
          foreign: confirmed.foreign,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(L10n.of(context).txnMarkedPaid(transaction.title)),
          backgroundColor: AppColors.success,
          action: SnackBarAction(
            label: L10n.of(context).txUndo,
            textColor: AppColors.onStatus,
            onPressed: () {
              ref
                  .read(upcomingProvider.notifier)
                  .markAsUnpaid(
                    transaction.id,
                    amount: changed ? transaction.amount : null,
                    foreign: transaction.counterCurrency == null
                        ? null
                        : ForeignAmount(
                            currency: transaction.counterCurrency!,
                            amount: transaction.counterAmount ?? 0,
                          ),
                  );
            },
          ),
        ),
      );
    }
  }

  void _skipTransaction(Transaction transaction) async {
    await ref.read(upcomingProvider.notifier).skipTransaction(transaction.id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(L10n.of(context).txnSkippedTitle(transaction.title)),
          backgroundColor: AppColors.textMuted,
        ),
      );
    }
  }

  Color _parseColor(String colorCode) {
    try {
      final hex = colorCode.replaceAll('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    } catch (e) {
      return const Color(0xFF667eea);
    }
  }

  IconData _getCategoryIcon(String categoryName) {
    final name = categoryName.toLowerCase();
    if (name.contains('food') ||
        name.contains('restaurant') ||
        name.contains('dining')) {
      return Icons.restaurant;
    } else if (name.contains('transport') ||
        name.contains('car') ||
        name.contains('gas')) {
      return Icons.directions_car;
    } else if (name.contains('shopping') || name.contains('shop')) {
      return Icons.shopping_bag;
    } else if (name.contains('entertainment') || name.contains('movie')) {
      return Icons.movie;
    } else if (name.contains('health') || name.contains('medical')) {
      return Icons.local_hospital;
    } else if (name.contains('bill') || name.contains('utility')) {
      return Icons.receipt_long;
    } else if (name.contains('subscription')) {
      return Icons.subscriptions;
    } else if (name.contains('rent') || name.contains('home')) {
      return Icons.home;
    } else if (name.contains('salary') || name.contains('income')) {
      return Icons.attach_money;
    }
    return Icons.category;
  }
}
