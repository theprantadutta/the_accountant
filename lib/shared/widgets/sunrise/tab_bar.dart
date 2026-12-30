import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_tokens.dart';
import 'package:the_accountant/shared/widgets/sunrise/pressable.dart';

/// How a tab's icon answers being chosen.
enum SunriseTabMotion {
  /// Turns an eighth, as a sun does.
  turn,

  /// Hops up and settles.
  hop,

  /// Shrinks to its baseline and grows back, as a chart's bars do.
  grow,

  /// Spreads sideways and closes up.
  spread,
}

/// One destination in the [SunriseTabBar].
class SunriseTabItem {
  const SunriseTabItem({
    required this.icon,
    required this.label,
    required this.motion,
    this.key,
    this.badge = false,
  });

  final IconData icon;
  final String label;
  final SunriseTabMotion motion;

  /// For the walkthrough to point at.
  final GlobalKey? key;

  /// Show an unread dot.
  final bool badge;
}

/// One entry of the menu that holding Add opens.
class SunriseAddAction {
  const SunriseAddAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

/// The five-slot tab bar: two tabs, the Add button, two tabs.
///
/// A pill floating over the page. The chosen tab's icon sits in a smaller pill
/// of the same shape, which glides from tab to tab with the words left clear
/// below it. The page changes on the tap; the motion runs alongside it.
class SunriseTabBar extends StatelessWidget {
  const SunriseTabBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.onAdd,
    required this.addLabel,
    this.addActions = const [],
    this.addKey,
  }) : assert(items.length == 4, 'two tabs either side of Add');

  final List<SunriseTabItem> items;
  final int currentIndex;

  /// Called for the chosen tab too, so it can be scrolled back to its top.
  final ValueChanged<int> onTap;
  final VoidCallback onAdd;
  final String addLabel;

  /// What holding Add offers. Each is also reachable without holding.
  final List<SunriseAddAction> addActions;
  final GlobalKey? addKey;

  static const double _height = 70;
  static const double _side = 14;

  /// Between the bar's ends and its first and last tab.
  static const double _ends = 8;

  /// Add needs less room than a tab, and the words need all they can get.
  static const double _addSlot = 62;

  /// The highlight, and the space each icon sits in.
  static const Size _pill = Size(58, 32);
  static const double _pillTop = 10;
  static const double _labelGap = 4;

  /// Clear space either side of a word.
  static const double _labelPad = 3;

  /// The smallest the words are set to make the longest one fit. A word too
  /// long even for that shrinks by itself.
  static const double _minLabelSize = 9.5;

  /// One size for all four words, so that a long one does not look like a
  /// smaller tab than its neighbours.
  double _labelSize(BuildContext context, double slot) {
    final full = SunriseType.tabLabel.fontSize!;
    var widest = 0.0;
    for (final item in items) {
      final painter = TextPainter(
        // As wide as it gets, so nothing changes size on being chosen.
        text: TextSpan(
          text: item.label,
          style: SunriseType.tabLabel.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    final room = slot - _labelPad * 2;
    if (widest <= room) return full;
    return math.max(_minLabelSize, full * room / widest);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final inset = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      // The page fades out under the bar, so rows passing below it do not
      // show around its edges as cut-off text.
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.base.withValues(alpha: 0), c.base],
          stops: const [0, .75],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          _side,
          8,
          _side,
          inset > 0 ? inset + 4 : 12,
        ),
        child: Align(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            // Solid. Frosted, it blurred the page behind it on every frame of
            // every scroll, for the twentieth of it that showed through.
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color.alphaBlend(c.tabBar, c.base),
                borderRadius: BorderRadius.circular(_height / 2),
                border: Border.all(color: c.tabBarBorder),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 10),
                    blurRadius: 28,
                    spreadRadius: -10,
                    color: c.isDark
                        ? const Color(0x99020414)
                        : const Color(0x332A1F6B),
                  ),
                ],
              ),
              child: SizedBox(
                height: _height,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final slot = (box.maxWidth - _ends * 2 - _addSlot) / 4;
                    final size = _labelSize(context, slot);
                    final at =
                        _ends +
                        slot * currentIndex +
                        (currentIndex < 2 ? 0 : _addSlot);
                    return Stack(
                      children: [
                        AnimatedPositionedDirectional(
                          key: const Key('tab_highlight'),
                          duration: SunriseMotion.of(
                            context,
                            const Duration(milliseconds: 340),
                          ),
                          curve: SunriseMotion.emphasized,
                          start: at + (slot - _pill.width) / 2,
                          width: _pill.width,
                          top: _pillTop,
                          height: _pill.height,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: c.tintPeach,
                              borderRadius: BorderRadius.circular(
                                _pill.height / 2,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: _ends,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _tab(context, 0, size),
                              _tab(context, 1, size),
                              SizedBox(
                                width: _addSlot,
                                child: _AddButton(
                                  key: addKey,
                                  onTap: onAdd,
                                  label: addLabel,
                                  actions: addActions,
                                ),
                              ),
                              _tab(context, 2, size),
                              _tab(context, 3, size),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int i, double labelSize) {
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
            children: [
              const SizedBox(height: _pillTop),
              SizedBox(
                height: _pill.height,
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(end: active ? 1 : 0),
                        duration: SunriseMotion.of(
                          context,
                          const Duration(milliseconds: 340),
                        ),
                        builder: (_, t, _) => _moved(
                          item.motion,
                          t,
                          active,
                          Icon(item.icon, size: 24, color: color, fill: t),
                        ),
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
                ),
              ),
              const SizedBox(height: _labelGap),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _labelPad),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.topCenter,
                    child: Text(
                      item.label,
                      maxLines: 1,
                      style: SunriseType.tabLabel.copyWith(
                        color: color,
                        fontSize: labelSize,
                        letterSpacing: 0,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 7),
            ],
          ),
        ),
      ),
    );
  }

  /// [icon] partway, at [t], through its [motion]. Only the tab being chosen
  /// moves; the one being left just empties.
  static Widget _moved(
    SunriseTabMotion motion,
    double t,
    bool active,
    Widget icon,
  ) {
    final eased = Curves.easeOutCubic.transform(t);
    final swell = active ? math.sin(math.pi * t) : 0.0;
    return switch (motion) {
      SunriseTabMotion.turn => Transform.rotate(
        angle: active ? eased * math.pi / 4 : 0,
        child: icon,
      ),
      SunriseTabMotion.hop => Transform.translate(
        offset: Offset(0, -4 * swell),
        child: icon,
      ),
      SunriseTabMotion.grow => Transform.scale(
        scaleY: 1 - .4 * swell,
        alignment: Alignment.bottomCenter,
        child: icon,
      ),
      SunriseTabMotion.spread => Transform.scale(
        scaleX: 1 + .25 * swell,
        child: icon,
      ),
    };
  }
}

const double _addSize = 52;

class _AddButton extends StatelessWidget {
  const _AddButton({
    super.key,
    required this.onTap,
    required this.label,
    required this.actions,
  });

  final VoidCallback onTap;
  final String label;
  final List<SunriseAddAction> actions;

  Future<void> _openMenu(BuildContext context) async {
    final box = context.findRenderObject()! as RenderBox;
    final center = box.localToGlobal(box.size.center(Offset.zero));
    HapticFeedback.mediumImpact();
    final chosen = await showGeneralDialog<SunriseAddAction>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: const Color(0x8C05070F),
      transitionDuration: SunriseMotion.of(
        context,
        const Duration(milliseconds: 260),
      ),
      pageBuilder: (context, animation, _) =>
          _AddMenu(center: center, actions: actions, animation: animation),
      transitionBuilder: (_, _, _, child) => child,
    );
    chosen?.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Pressable(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        onLongPress: actions.isEmpty ? null : () => _openMenu(context),
        scale: .92,
        child: const Center(child: _AddDisc()),
      ),
    );
  }
}

/// The round + itself, turned into a × as [turn] goes from 0 to 1.
class _AddDisc extends StatelessWidget {
  const _AddDisc({this.turn = 0});

  final double turn;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Container(
      width: _addSize,
      height: _addSize,
      decoration: BoxDecoration(
        gradient: c.gradient,
        shape: BoxShape.circle,
        boxShadow: c.selectedShadow,
      ),
      alignment: Alignment.center,
      child: Transform.rotate(
        angle: turn * math.pi / 4,
        child: Icon(
          Symbols.add_rounded,
          color: c.onFill,
          size: 26,
          weight: 600,
        ),
      ),
    );
  }
}

/// The menu that grows up out of Add, whose + is now the × that closes it.
class _AddMenu extends StatelessWidget {
  const _AddMenu({
    required this.center,
    required this.actions,
    required this.animation,
  });

  final Offset center;
  final List<SunriseAddAction> actions;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final screen = MediaQuery.sizeOf(context);
    final width = math.min(260.0, screen.width - 32);
    final grown = CurvedAnimation(
      parent: animation,
      curve: SunriseMotion.emphasized,
      reverseCurve: Curves.easeInCubic,
    );
    return Stack(
      children: [
        Positioned(
          left: (center.dx - width / 2).clamp(16, screen.width - width - 16),
          width: width,
          bottom: screen.height - center.dy + _addSize / 2 + 18,
          child: FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: .3, end: 1).animate(grown),
              alignment: Alignment.bottomCenter,
              child: Material(
                color: c.surface,
                borderRadius: BorderRadius.circular(24),
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final action in actions)
                        InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => Navigator.of(context).pop(action),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  action.icon,
                                  size: 24,
                                  color: c.accentText,
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    action.label,
                                    style: SunriseType.body.copyWith(
                                      color: c.ink,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: center.dx - _addSize / 2,
          top: center.dy - _addSize / 2,
          child: Semantics(
            button: true,
            label: MaterialLocalizations.of(context).closeButtonTooltip,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: AnimatedBuilder(
                animation: grown,
                builder: (_, _) => _AddDisc(turn: grown.value),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
