import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/registry_icon.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/core/themes/app_typography.dart';
import 'package:the_accountant/core/utils/color_utils.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/features/objectives/providers/objectives_provider.dart';
import 'package:the_accountant/features/objectives/screens/add_objective_screen.dart';
import 'package:the_accountant/features/objectives/screens/objective_detail_screen.dart';
import 'package:the_accountant/features/objectives/services/objectives_service.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/shared/widgets/glass_card.dart';
import 'package:the_accountant/shared/widgets/sensitive.dart';
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';

/// Every goal, with how far along it is.
class ObjectivesListScreen extends ConsumerStatefulWidget {
  const ObjectivesListScreen({super.key});

  @override
  ConsumerState<ObjectivesListScreen> createState() =>
      _ObjectivesListScreenState();
}

class _ObjectivesListScreenState extends ConsumerState<ObjectivesListScreen> {
  bool _showArchived = false;

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(allObjectivesProvider);
    final currency = ref.watch(defaultCurrencyProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _showArchived
              ? L10n.of(context).goalArchivedTitle
              : L10n.of(context).settingsGoals,
        ),
        actions: [
          SunriseIconButton(
            tooltip: _showArchived
                ? L10n.of(context).budgetShowActive
                : L10n.of(context).budgetShowArchived,
            icon: _showArchived
                ? Symbols.inbox_rounded
                : Symbols.archive_rounded,
            onTap: () => setState(() => _showArchived = !_showArchived),
          ),
        ],
      ),
      floatingActionButton: _showArchived
          ? null
          : FloatingActionButton.extended(
              onPressed: _create,
              icon: const Icon(Icons.add),
              label: Text(L10n.of(context).goalNew),
            ),
      body: CappedBody(
        child: switch (all) {
          // Includes a reload in progress, which keeps the last list on screen.
          AsyncValue(hasValue: true, :final value?) => _body(value, currency),
          AsyncError() => Center(child: Text(L10n.of(context).goalLoadFailed)),
          _ => const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [ShimmerCard(), ShimmerCard(), ShimmerCard()],
            ),
          ),
        },
      ),
    );
  }

  Widget _body(List<ObjectiveWithProgress> all, String currency) {
    // Loans are their own thing, tracked on the Credit and Debt screen; this
    // list is about goals, so showing them here would be two answers to the
    // same question.
    final visible = all
        .where((o) => o.isGoal && o.isArchived == _showArchived)
        .toList();

    if (visible.isEmpty) {
      return _Empty(archived: _showArchived, onCreate: _create);
    }

    return RefreshIndicator(
      onRefresh: () => ref.refresh(allObjectivesProvider.future),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: visible.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ObjectiveCard(
            objective: visible[index],
            currency: currency,
            onTap: () => _open(visible[index]),
            onLongPress: () => _showActions(visible[index]),
          ),
        ),
      ),
    );
  }

  Future<void> _create() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddObjectiveScreen()),
    );
    ref.invalidate(allObjectivesProvider);
  }

  Future<void> _open(ObjectiveWithProgress objective) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ObjectiveDetailScreen(objectiveId: objective.objective.id),
      ),
    );
    ref.invalidate(allObjectivesProvider);
  }

  Future<void> _showActions(ObjectiveWithProgress objective) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Symbols.edit_rounded),
              title: Text(L10n.of(context).actionEdit),
              onTap: () => Navigator.pop(context, 'edit'),
            ),
            ListTile(
              leading: Icon(
                objective.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
              ),
              title: Text(
                objective.isPinned
                    ? L10n.of(context).goalHideFromHome
                    : L10n.of(context).goalShowOnHome,
              ),
              onTap: () => Navigator.pop(context, 'pin'),
            ),
            ListTile(
              leading: Icon(
                objective.isArchived
                    ? Icons.unarchive_outlined
                    : Symbols.archive_rounded,
              ),
              title: Text(
                objective.isArchived
                    ? L10n.of(context).trashRestore
                    : L10n.of(context).catArchive,
              ),
              onTap: () => Navigator.pop(context, 'archive'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    if (!mounted || action == null) return;
    final notifier = ref.read(objectivesProvider.notifier);
    final id = objective.objective.id;

    switch (action) {
      case 'edit':
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddObjectiveScreen(objective: objective),
          ),
        );
      case 'pin':
        await notifier.togglePinned(id);
      case 'archive':
        if (objective.isArchived) {
          await notifier.unarchiveObjective(id);
        } else {
          await notifier.archiveObjective(id);
        }
    }
    ref.invalidate(allObjectivesProvider);
  }
}

/// One goal: icon, name, a bar, and what is left to put in.
class ObjectiveCard extends ConsumerWidget {
  final ObjectiveWithProgress objective;
  final String currency;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const ObjectiveCard({
    super.key,
    required this.objective,
    required this.currency,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final useDecimals = ref.watch(defaultDecimalProvider);
    final numberFormat = ref.watch(numberFormatSettingProvider);
    final tint = ColorUtils.hexToColor(objective.objective.color);

    String money(int cents) => cents.formatCurrency(
      currency,
      useDecimals: useDecimals,
      numberFormat: numberFormat,
    );

    final fraction = (objective.progressPercent / 100).clamp(0.0, 1.0);
    final saved = money(objective.currentAmount);
    final target = money(objective.targetAmount);
    final toGo = money(objective.remainingAmount);

    return GlassCard(
      onTap: onTap,
      onLongPress: onLongPress,
      padding: AppSpacing.paddingLg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: RegistryIcon(
                  objective.objective.iconName,
                  size: 20,
                  color: tint,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      objective.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleSmall,
                    ),
                    SensitiveText(
                      L10n.of(context).goalSavedOfTarget(saved, target),
                      amounts: [saved, target],
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (objective.isComplete)
                Icon(Icons.check_circle, color: AppColors.success, size: 22),
            ],
          ),
          AppSpacing.gapMd,
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 6,
              backgroundColor: context.sunrise.toggleOff,
              color: objective.isComplete ? AppColors.success : tint,
            ),
          ),
          AppSpacing.gapSm,
          Row(
            children: [
              Expanded(
                child: SensitiveText(
                  objective.isComplete
                      ? L10n.of(context).goalReached
                      : L10n.of(context).goalToGo(toGo),
                  amounts: [if (!objective.isComplete) toGo],
                  style: AppTypography.bodySmall.copyWith(
                    color: objective.isComplete
                        ? AppColors.success
                        : AppColors.textSecondary,
                  ),
                ),
              ),
              if (objective.timeRemainingText != null)
                Text(
                  objective.timeRemainingText!,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final bool archived;
  final VoidCallback onCreate;

  const _Empty({required this.archived, required this.onCreate});

  @override
  Widget build(BuildContext context) => Center(
    child: EmptyState(
      icon: archived ? Symbols.archive_rounded : Symbols.flag_rounded,
      title: archived
          ? L10n.of(context).budgetNothingArchived
          : L10n.of(context).goalNoneYet,
      message: archived
          ? L10n.of(context).goalArchivedEmptyHint
          : L10n.of(context).goalEmptyHint,
      actionLabel: archived ? null : L10n.of(context).goalCreate,
      onAction: onCreate,
    ),
  );
}
