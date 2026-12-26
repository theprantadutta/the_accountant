import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_tokens.dart';
import 'package:the_accountant/shared/widgets/sunrise/pressable.dart';

/// One destination in the [SunriseTabBar].
class SunriseTabItem {
  const SunriseTabItem({
    required this.icon,
    required this.label,
    this.key,
    this.badge = false,
  });

  final IconData icon;
  final String label;

  /// For the walkthrough to point at.
  final GlobalKey? key;

  /// Show an unread dot.
  final bool badge;
}

/// The five-slot tab bar: two tabs, the Add button, two tabs.
class SunriseTabBar extends StatelessWidget {
  const SunriseTabBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.onAdd,
    required this.addLabel,
    this.addKey,
  }) : assert(items.length == 4, 'two tabs either side of Add');

  final List<SunriseTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;
  final String addLabel;
  final GlobalKey? addKey;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final bottom = MediaQuery.paddingOf(context).bottom;
    // Solid. Frosted, it blurred the page behind it on every frame of every
    // scroll, for the twentieth of it that showed through.
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Color.alphaBlend(c.tabBar, c.base),
        border: Border(top: BorderSide(color: c.tabBarBorder)),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 8, bottom: bottom > 0 ? bottom : 10),
        child: SizedBox(
          height: 52,
          child: Row(
            children: [
              _tab(context, 0),
              _tab(context, 1),
              Expanded(
                child: _AddButton(onTap: onAdd, label: addLabel, key: addKey),
              ),
              _tab(context, 2),
              _tab(context, 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int i) {
    final c = context.sunrise;
    final item = items[i];
    final active = i == currentIndex;
    final color = active ? c.accentText : c.muted;
    return Expanded(
      child: Semantics(
        selected: active,
        button: true,
        label: item.label,
        child: Pressable(
          key: item.key,
          onTap: () {
            HapticFeedback.selectionClick();
            onTap(i);
          },
          scale: .92,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(end: active ? 1 : 0),
                    duration: SunriseMotion.tab,
                    builder: (_, fill, _) =>
                        Icon(item.icon, size: 24, color: color, fill: fill),
                  ),
                  if (item.badge)
                    PositionedDirectional(
                      top: 0,
                      end: -2,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: c.negative,
                          shape: BoxShape.circle,
                          border: Border.all(color: c.base, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: SunriseType.tabLabel.copyWith(
                  color: color,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({super.key, required this.onTap, required this.label});

  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Semantics(
      button: true,
      label: label,
      child: Pressable(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        scale: .92,
        child: Center(
          child: Container(
            width: 49,
            height: 49,
            decoration: BoxDecoration(
              gradient: c.gradient,
              borderRadius: BorderRadius.circular(SunriseRadius.category),
              boxShadow: c.selectedShadow,
            ),
            alignment: Alignment.center,
            child: Icon(
              Symbols.add_rounded,
              color: c.onFill,
              size: 25,
              weight: 600,
            ),
          ),
        ),
      ),
    );
  }
}
