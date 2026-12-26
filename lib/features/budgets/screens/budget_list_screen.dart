import 'dart:math' as math;

import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/utils/color_utils.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/core/utils/icon_registry.dart';
import 'package:the_accountant/features/ai/screens/monthly_summary_screen.dart';
import 'package:the_accountant/features/categories/providers/category_provider.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/shared/widgets/sensitive.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/features/budgets/domain/budget_engine.dart';
import 'package:the_accountant/features/budgets/providers/budget_provider.dart';
import 'package:the_accountant/features/budgets/screens/add_budget_screen.dart';
import 'package:the_accountant/features/budgets/screens/budget_detail_screen.dart';
import 'package:the_accountant/features/settings/widgets/confirmation_dialog.dart';
import 'package:the_accountant/shared/widgets/budget_progress.dart';
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';

/// Every budget, with what each has consumed this period.
///
/// Budgets used to be create-only here: there was no way to edit, delete or
/// archive one from anywhere in the app, though the methods to do so existed.
class BudgetListScreen extends ConsumerStatefulWidget {
  const BudgetListScreen({super.key});

  @override
  ConsumerState<BudgetListScreen> createState() => _BudgetListScreenState();
}

class _BudgetListScreenState extends ConsumerState<BudgetListScreen> {
  bool _showArchived = false;

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final budgetState = ref.watch(budgetProvider);
    final visible = budgetState.budgets
        .where((b) => _showArchived ? b.isArchived : !b.isArchived)
        .toList();
    final progress = ref.watch(_budgetProgressProvider).value ?? const {};
    final ready = [for (final b in visible) ?progress[b.id]];

    return Scaffold(
      backgroundColor: c.base,
      body: SunriseBackground(
        child: SafeArea(
          bottom: false,
          child: CappedBody(
            child: Column(
              children: [
                PushHeader(
                  title: _showArchived
                      ? l10n.budgetArchivedTitle
                      : l10n.settingsBudgets,
                  actions: [
                    SunriseIconButton(
                      tooltip: _showArchived
                          ? l10n.budgetShowActive
                          : l10n.budgetShowArchived,
                      icon: _showArchived
                          ? Symbols.inbox_rounded
                          : Symbols.archive_rounded,
                      onTap: () =>
                          setState(() => _showArchived = !_showArchived),
                    ),
                    SunriseIconButton(
                      tooltip: l10n.budgetNew,
                      icon: Symbols.add_rounded,
                      onTap: _createBudget,
                    ),
                  ],
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: SunriseMotion.of(
                      context,
                      const Duration(milliseconds: 220),
                    ),
                    child: _body(
                      l10n,
                      visible,
                      ready,
                      loading:
                          budgetState.isLoading ||
                          (visible.isNotEmpty && ready.isEmpty),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(
    L10n l10n,
    List<BudgetView> visible,
    List<BudgetProgress> ready, {
    required bool loading,
  }) {
    const sides = EdgeInsets.fromLTRB(
      SunriseSpace.screenX,
      0,
      SunriseSpace.screenX,
      32,
    );
    if (loading) {
      return ListView(
        key: const ValueKey('loading'),
        padding: sides,
        children: const [
          ShimmerCard(height: 122),
          SizedBox(height: 26),
          ShimmerCard(height: 128),
          SizedBox(height: SunriseSpace.gap),
          ShimmerCard(height: 128),
        ],
      );
    }
    if (visible.isEmpty) {
      return _EmptyBudgets(
        key: ValueKey('empty-$_showArchived'),
        archived: _showArchived,
        onCreate: _showArchived ? null : _createBudget,
      );
    }
    final categories = ref.watch(categoryProvider).categories;
    return SoftEdge(
      key: ValueKey('list-$_showArchived'),
      child: RefreshIndicator(
        onRefresh: () =>
            ref.read(budgetProvider.notifier).loadBudgets(silent: true),
        child: ListView(
          padding: sides,
          children: [
            if (!_showArchived) ...[
              ?_BudgetSummary.of(ready),
              SectionTitle(
                l10n.settingsBudgets,
                trailing: Text(
                  l10n.walletsGoalsSub(visible.length),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: SunriseType.label.copyWith(
                    color: context.sunrise.muted,
                  ),
                ),
              ),
            ],
            for (final p in ready) ...[
              _card(p, categories),
              const SizedBox(height: SunriseSpace.gap),
            ],
            if (!_showArchived)
              Center(
                child: TextButton(
                  onPressed: () {
                    final now = DateTime.now();
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => MonthlySummaryScreenGated(
                          month: DateTime(now.year, now.month),
                        ),
                      ),
                    );
                  },
                  child: Text(l10n.summaryTitle),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _card(BudgetProgress p, List<Category> categories) {
    // A budget on one category wears that category's icon and colour.
    final only = p.budget.categoryIds.length == 1
        ? categories
              .where((cat) => cat.id == p.budget.categoryIds.single)
              .firstOrNull
        : null;
    return BudgetProgressCard(
      key: ValueKey(p.budget.id),
      progress: p,
      currency: p.currency,
      icon: only == null ? null : IconRegistry.getIcon(only.iconName),
      emoji: only == null ? null : IconRegistry.emojiOf(only.iconName),
      tint: only == null ? null : ColorUtils.hexToColor(only.colorCode),
      onTap: () => _openBudget(p.budget),
      onLongPress: () => _showActions(p.budget),
    );
  }

  Future<void> _createBudget() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddBudgetScreen()),
    );
  }

  Future<void> _openBudget(BudgetView budget) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BudgetDetailScreen(budgetId: budget.id),
      ),
    );
  }

  Future<void> _editBudget(BudgetView budget) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddBudgetScreen(budget: budget)),
    );
  }

  Future<void> _showActions(BudgetView budget) async {
    final action = await showSunriseSheet<String>(
      context: context,
      builder: (context) {
        final l10n = L10n.of(context);
        return SunriseBottomSheet(
          title: budget.name,
          child: Column(
            children: [
              SheetAction(
                icon: Symbols.edit_rounded,
                label: l10n.actionEdit,
                onTap: () => Navigator.pop(context, 'edit'),
              ),
              SheetAction(
                icon: Symbols.keep_rounded,
                label: budget.isPinned ? l10n.budgetUnpin : l10n.budgetPinToTop,
                onTap: () => Navigator.pop(context, 'pin'),
              ),
              SheetAction(
                icon: budget.isArchived
                    ? Symbols.unarchive_rounded
                    : Symbols.archive_rounded,
                label: budget.isArchived ? l10n.trashRestore : l10n.catArchive,
                subtitle: budget.isArchived
                    ? l10n.budgetStartCounting
                    : l10n.budgetStopCounting,
                onTap: () => Navigator.pop(context, 'archive'),
              ),
              SheetAction(
                icon: Symbols.delete_rounded,
                label: l10n.actionDelete,
                destructive: true,
                onTap: () => Navigator.pop(context, 'delete'),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted || action == null) return;
    final notifier = ref.read(budgetProvider.notifier);

    switch (action) {
      case 'edit':
        await _editBudget(budget);
      case 'pin':
        await notifier.setPinned(budget.id, !budget.isPinned);
      case 'archive':
        await notifier.setArchived(budget.id, !budget.isArchived);
      case 'delete':
        final confirmed = await showConfirmationDialog(
          context: context,
          title: L10n.of(context).budgetDeleteTitle(budget.name),
          message: L10n.of(context).budgetDeleteBody,
          confirmText: L10n.of(context).actionDelete,
          isDangerous: true,
        );
        if (confirmed == true) await notifier.deleteBudget(budget.id);
    }
  }
}

/// Every budget's progress this period, by budget id. Worked out again when the
/// budgets change, keeping the old figures up meanwhile so nothing flickers.
final _budgetProgressProvider =
    FutureProvider.autoDispose<Map<String, BudgetProgress>>((ref) async {
      final budgets = ref.watch(budgetProvider).budgets;
      final engine = BudgetEngine(ref.watch(databaseProvider));
      return {
        for (final p in await engine.progressForAll(budgets)) p.budget.id: p,
      };
    });

/// What is left across the spending budgets, with the share used as a ring.
class _BudgetSummary extends ConsumerWidget {
  const _BudgetSummary._(this.budgets);

  final List<BudgetProgress> budgets;

  /// Null when the budgets cannot honestly be added up: none for spending, or
  /// limits in different currencies.
  static Widget? of(List<BudgetProgress> all) {
    final spending = [
      for (final p in all)
        if (!p.budget.isIncome) p,
    ];
    if (spending.isEmpty) return null;
    if (spending.map((p) => p.currency).toSet().length > 1) return null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: _BudgetSummary._(spending),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final c = context.sunrise;
    final limit = budgets.fold(0, (sum, p) => sum + p.limit);
    final spent = budgets.fold(0, (sum, p) => sum + p.spent);
    final over = spent > limit;
    final left = (limit - spent).abs().formatCurrency(
      budgets.first.currency,
      useDecimals: ref.watch(defaultDecimalProvider),
      numberFormat: ref.watch(numberFormatSettingProvider),
    );
    final fraction = limit <= 0 ? 0.0 : spent / limit;
    // Only said when they all end together.
    final ends = budgets.map((p) => p.window.end).toSet();
    final days = ends.length == 1
        ? ends.single.difference(DateTime.now()).inDays
        : null;
    final still = MediaQuery.disableAnimationsOf(context);

    return SunriseCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SensitiveText(
                  over
                      ? l10n.budgetAmountOver(left)
                      : l10n.budgetAmountLeft(left),
                  amounts: [left],
                  maxLines: 2,
                  style: SunriseType.heroTitle.copyWith(
                    color: over ? c.negative : c.ink,
                  ),
                ),
                if (days != null && days >= 0) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.budgetDaysLeft(days),
                    style: SunriseType.label.copyWith(color: c.muted),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 14),
          SizedBox.square(
            dimension: 84,
            child: TweenAnimationBuilder<double>(
              tween: Tween(
                begin: still ? fraction.clamp(0, 1) : 0,
                end: fraction.clamp(0, 1),
              ),
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 620),
              curve: Curves.easeOutCubic,
              builder: (_, v, child) => CustomPaint(
                painter: _RingPainter(
                  value: v,
                  color: over ? c.negative : c.accent,
                ),
                child: child,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: FittedBox(
                    child: Text(
                      '${(fraction * 100).round()}%',
                      style: SunriseType.section.copyWith(color: c.ink),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const width = 10.0;
    final rect = (Offset.zero & size).deflate(width / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawOval(rect, paint..color = color.withValues(alpha: .16));
    if (value > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * value,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color;
}

class _EmptyBudgets extends StatelessWidget {
  final bool archived;
  final VoidCallback? onCreate;

  const _EmptyBudgets({super.key, required this.archived, this.onCreate});

  @override
  Widget build(BuildContext context) => Center(
    child: EmptyState(
      icon: archived ? Symbols.archive_rounded : Symbols.donut_large_rounded,
      title: archived
          ? L10n.of(context).budgetNothingArchived
          : L10n.of(context).budgetNoneYet,
      message: archived
          ? L10n.of(context).budgetArchivedEmptyHint
          : L10n.of(context).budgetEmptyHint,
      actionLabel: archived || onCreate == null
          ? null
          : L10n.of(context).budgetCreate,
      onAction: onCreate,
    ),
  );
}
