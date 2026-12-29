import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/features/dashboard/providers/net_worth_preferences_provider.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/core/services/financial_calculation_service.dart';
import 'package:the_accountant/core/services/currency_service.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/l10n/app_l10n.dart';
import 'package:the_accountant/features/categories/providers/category_provider.dart'
    as cat_provider;

class FinancialData {
  final double totalBalance;
  final double monthlyIncome;
  final double monthlyExpenses;
  final double monthlyGrowthPercentage;
  final Map<String, double> categorySpending;
  final Map<String, double> budgetProgress;
  final List<BudgetProgressItem> budgetProgressDetails;
  final List<Transaction> recentTransactions;
  final String displayCurrency;
  final bool isLoading;
  final String? error;

  FinancialData({
    required this.totalBalance,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.monthlyGrowthPercentage,
    required this.categorySpending,
    required this.budgetProgress,
    required this.budgetProgressDetails,
    required this.recentTransactions,
    this.displayCurrency = 'USD',
    this.isLoading = false,
    this.error,
  });

  FinancialData copyWith({
    double? totalBalance,
    double? monthlyIncome,
    double? monthlyExpenses,
    double? monthlyGrowthPercentage,
    Map<String, double>? categorySpending,
    Map<String, double>? budgetProgress,
    List<BudgetProgressItem>? budgetProgressDetails,
    List<Transaction>? recentTransactions,
    String? displayCurrency,
    bool? isLoading,
    String? error,
  }) {
    return FinancialData(
      totalBalance: totalBalance ?? this.totalBalance,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      monthlyExpenses: monthlyExpenses ?? this.monthlyExpenses,
      monthlyGrowthPercentage:
          monthlyGrowthPercentage ?? this.monthlyGrowthPercentage,
      categorySpending: categorySpending ?? this.categorySpending,
      budgetProgress: budgetProgress ?? this.budgetProgress,
      budgetProgressDetails:
          budgetProgressDetails ?? this.budgetProgressDetails,
      recentTransactions: recentTransactions ?? this.recentTransactions,
      displayCurrency: displayCurrency ?? this.displayCurrency,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class FinancialDataNotifier extends Notifier<FinancialData> {
  late FinancialCalculationService _calculationService;
  late CurrencyService _currencyService;
  late String _displayCurrency;
  late bool _includeCreditCards;

  /// Whether anything has been read yet. Only the first read shows a skeleton:
  /// after it, what is on screen stays until the new figures replace it.
  bool _loaded = false;

  @override
  FinancialData build() {
    _loaded = false;
    final db = ref.watch(databaseProvider);
    _includeCreditCards = ref.watch(creditCardsInNetWorthProvider);
    _currencyService = ref.watch(currencyServiceProvider);
    _displayCurrency = ref.watch(defaultCurrencyProvider);
    _calculationService = FinancialCalculationService(db, _currencyService);

    // Schedule data loading after the initial state is set to avoid
    // reading the state of an uninitialized provider during build.
    Future.microtask(loadFinancialData);

    return FinancialData(
      totalBalance: 0.0,
      monthlyIncome: 0.0,
      monthlyExpenses: 0.0,
      monthlyGrowthPercentage: 0.0,
      categorySpending: {},
      budgetProgress: {},
      budgetProgressDetails: const [],
      recentTransactions: [],
      displayCurrency: _displayCurrency,
      isLoading: true,
    );
  }

  Future<void> loadFinancialData({bool silent = false}) async {
    if (!silent) state = state.copyWith(isLoading: !_loaded, error: null);

    try {
      // Calculate current month date range
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      final endOfMonth = DateTime(now.year, now.month + 1, 0);

      // Load all financial data in parallel with currency conversion
      final results = await Future.wait([
        _calculationService.getTotalBalanceConverted(
          _displayCurrency,
          includeCreditCards: _includeCreditCards,
        ),
        _calculationService.getTotalIncomeConverted(
          startDate: startOfMonth,
          endDate: endOfMonth,
          targetCurrency: _displayCurrency,
        ),
        _calculationService.getTotalExpensesConverted(
          startDate: startOfMonth,
          endDate: endOfMonth,
          targetCurrency: _displayCurrency,
        ),
        _calculationService.getMonthlyGrowthPercentage(),
        _calculationService.getSpendingByCategoryConverted(_displayCurrency),
        _calculationService.getBudgetProgress(),
        _calculationService.getBudgetProgressDetails(),
        _calculationService.getRecentTransactions(),
      ]);
      // Callers fire this and move on, so the provider can be gone by now.
      if (!ref.mounted) return;

      // Money values arrive as integer minor units (cents) from the calculation
      // service; this provider exposes them as major-unit dollars (double).
      state = state.copyWith(
        totalBalance: (results[0] as int) / 100.0,
        monthlyIncome: (results[1] as int) / 100.0,
        monthlyExpenses: (results[2] as int) / 100.0,
        monthlyGrowthPercentage: results[3] as double,
        categorySpending: (results[4] as Map<String, int>).map(
          (k, v) => MapEntry(k, v / 100.0),
        ),
        budgetProgress: results[5] as Map<String, double>,
        budgetProgressDetails: results[6] as List<BudgetProgressItem>,
        recentTransactions: results[7] as List<Transaction>,
        displayCurrency: _displayCurrency,
        isLoading: false,
      );
      _loaded = true;
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        error: appL10n.dashLoadFailed(e.toString()),
      );
    }
  }

  Future<void> refreshData() async {
    await loadFinancialData();
  }

  // Get category spending with category names
  Map<String, double> getCategorySpendingWithNames() {
    final categories = ref.read(cat_provider.categoryProvider).categories;
    final Map<String, double> namedSpending = {};

    state.categorySpending.forEach((categoryId, amount) {
      final category = categories.firstWhere(
        (c) => c.id == categoryId,
        orElse: () => cat_provider.Category(
          id: categoryId,
          name: appL10n.categoryUnknown,
          colorCode: '#999999',
          type: 'expense',
          isDefault: false,
        ),
      );
      namedSpending[category.name] = amount;
    });

    return namedSpending;
  }
}

final financialDataProvider =
    NotifierProvider<FinancialDataNotifier, FinancialData>(() {
      return FinancialDataNotifier();
    });

// Convenience providers for specific data
final totalBalanceProvider = Provider<double>((ref) {
  return ref.watch(financialDataProvider).totalBalance;
});

final monthlyIncomeProvider = Provider<double>((ref) {
  return ref.watch(financialDataProvider).monthlyIncome;
});

final monthlyExpensesProvider = Provider<double>((ref) {
  return ref.watch(financialDataProvider).monthlyExpenses;
});

final monthlyGrowthProvider = Provider<double>((ref) {
  return ref.watch(financialDataProvider).monthlyGrowthPercentage;
});

final recentTransactionsProvider = Provider<List<Transaction>>((ref) {
  return ref.watch(financialDataProvider).recentTransactions;
});

final categorySpendingProvider = Provider<Map<String, double>>((ref) {
  return ref
      .watch(financialDataProvider.notifier)
      .getCategorySpendingWithNames();
});

final budgetProgressDetailsProvider = Provider<List<BudgetProgressItem>>((ref) {
  return ref.watch(financialDataProvider).budgetProgressDetails;
});

final financialDisplayCurrencyProvider = Provider<String>((ref) {
  return ref.watch(financialDataProvider).displayCurrency;
});
