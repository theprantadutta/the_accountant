import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';
import 'package:the_accountant/core/providers/privacy_provider.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/utils/currency_formatter.dart';
import 'package:the_accountant/features/budgets/domain/budget_engine.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sensitive.dart';

/// One budget's card: name, spend against limit, a bar, and how it is pacing.
///
/// Purely presentational. It used to work out the spend itself, filtering on a
/// deprecated `type` column that nothing writes, so every card read zero spent
/// and a full limit remaining no matter what the user had recorded. Consumption
/// now arrives already calculated by [BudgetEngine], the one place that does it.
class BudgetProgressCard extends ConsumerWidget {
  final BudgetProgress progress;
  final String currency;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// The look of the category it covers, when it covers just one.
  final IconData? icon;
  final String? emoji;
  final Color? tint;

  const BudgetProgressCard({
    super.key,
    required this.progress,
    required this.currency,
    this.onTap,
    this.onLongPress,
    this.icon,
    this.emoji,
    this.tint,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final useDecimals = ref.watch(defaultDecimalProvider);
    final numberFormat = ref.watch(numberFormatSettingProvider);
    final l10n = L10n.of(context);

    String money(int cents) => cents.formatCurrency(
      currency,
      useDecimals: useDecimals,
      numberFormat: numberFormat,
    );

    final fraction = progress.fraction.clamp(0.0, 1.0);
    final remaining = progress.remaining;
    final isOver = progress.isOver;
    final left = money(remaining.abs());
    // Read out only what is on screen.
    final hidden = ref.watch(amountsHiddenProvider);

    final c = context.sunrise;
    final accent = isOver ? c.negative : tint ?? c.accent;

    return Semantics(
      button: onTap != null,
      label: l10n.budgetCardSemantics(
        progress.budget.name,
        hidden ? l10n.amountHidden : money(progress.spent),
        hidden ? l10n.amountHidden : money(progress.limit),
      ),
      child: SunriseCard(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconTile(
                  icon: icon ?? Symbols.donut_large_rounded,
                  emoji: emoji,
                  color: tint ?? c.accent,
                  size: 39,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    progress.budget.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: SunriseType.rowTitle.copyWith(color: c.ink),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${(progress.fraction * 100).round()}%',
                  style: SunriseType.amount.copyWith(
                    color: isOver ? c.negative : c.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            _PaceBar(fraction: fraction, accent: accent, progress: progress),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Sensitive(
                    // Shrunk rather than cut: half a figure is a wrong figure.
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        '${money(progress.spent)} / ${money(progress.limit)}',
                        maxLines: 1,
                        style: SunriseType.caption.copyWith(color: c.muted),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SensitiveText(
                    isOver
                        ? l10n.budgetAmountOver(left)
                        : l10n.budgetAmountLeft(left),
                    amounts: [left],
                    textAlign: TextAlign.end,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: SunriseType.label.copyWith(
                      color: isOver ? c.negative : c.positive,
                      fontWeight: FontWeight.w700,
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
}

/// The spend bar, with a tick showing how far through the period we are.
///
/// The tick is what turns a bar into a judgement: half a budget spent is fine
/// halfway through the month and a problem on the third.
class _PaceBar extends StatelessWidget {
  final double fraction;
  final Color accent;
  final BudgetProgress progress;

  const _PaceBar({
    required this.fraction,
    required this.accent,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final pace = progress.paceAt(DateTime.now()).clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return SizedBox(
          height: 9,
          child: Stack(
            children: [
              ProgressTrack(value: fraction, color: accent),
              if (pace > 0 && pace < 1)
                Positioned(
                  left: (width * pace).clamp(0.0, width - 2),
                  child: Container(
                    width: 2,
                    height: 9,
                    color: AppColors.textPrimary.withValues(alpha: 0.55),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
