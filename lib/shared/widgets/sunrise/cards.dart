import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_tokens.dart';
import 'package:the_accountant/shared/widgets/sunrise/alpine_scene.dart';
import 'package:the_accountant/shared/widgets/sunrise/pressable.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise_background.dart';

/// The fill of a card at night: a faint lift from the top-left.
const nightCardGradient = LinearGradient(
  begin: Alignment(-1, -.6),
  end: Alignment(1, .6),
  colors: [Color(0xFF1D2740), Color(0xFF181F33)],
  stops: [0, .88],
);

/// A white (or dark-surface) card, radius 22. The basic Sunrise container.
class SunriseCard extends StatelessWidget {
  const SunriseCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(SunriseSpace.card),
    this.radius = SunriseRadius.card,
    this.onTap,
    this.onLongPress,
    this.color,
    this.border,
    this.shadow = true,
    this.glass = false,
    this.margin,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? color;
  final BoxBorder? border;
  final bool shadow;

  /// Frosted instead of solid (the Today net-worth card).
  final bool glass;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final r = BorderRadius.circular(radius);
    Widget body = Padding(padding: padding, child: child);
    if (glass) {
      body = DecoratedBox(
        decoration: BoxDecoration(borderRadius: r, boxShadow: c.glassShadow),
        child: SunriseGlass(
          radius: r,
          blur: 10,
          color: c.isDark ? c.glass : c.surface.withValues(alpha: .75),
          border: border,
          child: body,
        ),
      );
    } else {
      // A hairline ring on every plain card; at night a faint lift from the
      // top-left, as if the moon caught the edge.
      body = DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? c.surface,
          gradient: color == null && c.isDark ? nightCardGradient : null,
          borderRadius: r,
          border: border ?? Border.all(color: c.tabBarBorder),
          boxShadow: shadow ? c.cardShadow : null,
        ),
        child: body,
      );
    }
    if (margin != null) body = Padding(padding: margin!, child: body);
    if (onTap == null && onLongPress == null) return body;
    return Pressable(onTap: onTap, onLongPress: onLongPress, child: body);
  }
}

/// The hero card: the theme's sky with its mountains along the bottom.
///
/// Pass [gradient] for a card painted in its own colour (a wallet's), which
/// keeps white text and leaves the landscape out.
///
/// Motion: the sun (or moon) leads, rising into place over 900 ms the first
/// time the card is built, driven by time and settling without overshoot so
/// it reads as dawn rather than a bounce. Skipped when the system asks for
/// reduced motion.
class GradientCard extends StatelessWidget {
  const GradientCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(SunriseSpace.hero),
    this.radius = SunriseRadius.hero,
    this.onTap,
    this.height,
    this.gradient,
    this.highlight = true,
    this.scenery = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final double? height;
  final Gradient? gradient;

  /// The soft bloom of light on the sky.
  final bool highlight;

  /// Whether the mountains are drawn. Off for cards too short to hold them.
  final bool scenery;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final r = BorderRadius.circular(radius);
    final custom = gradient != null;
    final ink = custom ? Colors.white : c.onHero;
    final still = MediaQuery.disableAnimationsOf(context);
    Widget card = Container(
      height: height,
      decoration: BoxDecoration(
        gradient: gradient ?? c.heroGradient,
        borderRadius: r,
        border: c.isDark && !custom
            ? Border.all(color: const Color(0x33B4B6FF))
            : null,
        boxShadow: custom ? c.gradientShadow : c.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: r,
        child: Stack(
          children: [
            if (highlight)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: custom
                        ? RadialGradient(
                            center: const Alignment(.6, -.55),
                            radius: .8,
                            colors: [
                              Colors.white.withValues(alpha: .22),
                              Colors.white.withValues(alpha: 0),
                            ],
                          )
                        : RadialGradient(
                            center: const Alignment(.68, .56),
                            radius: .9,
                            colors: [
                              c.heroBloom,
                              c.heroBloom.withValues(alpha: 0),
                            ],
                          ),
                  ),
                ),
              ),
            if (scenery && !custom)
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: still ? 1 : 0, end: 1),
                  duration: const Duration(milliseconds: 900),
                  curve: SunriseMotion.emphasized,
                  builder: (context, rise, _) => AlpineScene(rise: rise),
                ),
              ),
            Padding(
              padding: padding,
              child: DefaultTextStyle.merge(
                style: TextStyle(color: ink),
                child: IconTheme.merge(
                  data: IconThemeData(color: ink),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (onTap != null) card = Pressable(onTap: onTap, child: card);
    return card;
  }
}

/// The big figure in a hero sky. A long one shrinks to stop short of the sun
/// or moon, which would swallow its end.
class HeroFigure extends StatelessWidget {
  const HeroFigure(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    widthFactor: .73,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        maxLines: 1,
        style: SunriseType.balance.copyWith(color: context.sunrise.onHero),
      ),
    ),
  );
}

/// A small frosted pill on a hero sky ("+৳3,198 this month").
class HeroTag extends StatelessWidget {
  const HeroTag({super.key, required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final fg = c.isDark ? const Color(0xFFE1E7FF) : const Color(0xFF332969);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: c.isDark ? const Color(0xBF161B40) : const Color(0xBAFFFFFF),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 15,
              color: c.isDark ? const Color(0xFF9AEFCE) : fg,
            ),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: SunriseType.caption.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// An emoji drawn where an icon of [size] would be.
///
/// Emoji glyphs carry their own colour, so unlike an icon this takes none.
class EmojiGlyph extends StatelessWidget {
  const EmojiGlyph(this.emoji, {super.key, required this.size});

  final String emoji;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    emoji,
    textAlign: TextAlign.center,
    style: TextStyle(fontSize: size * .9, height: 1),
  );
}

/// A rounded square holding an icon on a tinted fill.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.emoji,
    required this.color,
    this.background,
    this.size = 40,
    this.radius = SunriseRadius.iconTile,
    this.iconSize,
    this.fill = 0,
    this.gradient,
  });

  final IconData icon;
  final Color color;

  /// Shown instead of [icon] when the user chose an emoji.
  final String? emoji;

  /// Defaults to [color] at 12%.
  final Color? background;
  final double size;
  final double radius;
  final double? iconSize;
  final double fill;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final isDark = context.sunrise.isDark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: gradient == null
            ? background ?? color.withValues(alpha: isDark ? .18 : .12)
            : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.center,
      child: emoji != null
          ? EmojiGlyph(emoji!, size: iconSize ?? size * .5)
          : Icon(icon, size: iconSize ?? size * .5, color: color, fill: fill),
    );
  }
}

/// Earned / Spent style tile: icon, label, big value.
class SunriseStatCard extends StatelessWidget {
  const SunriseStatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    this.onTap,
    this.trailing,
    this.footer,
    this.wrapValue,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Widget? footer;

  /// Wraps the value, such as to hide it while amounts are hidden.
  final Widget Function(Widget value)? wrapValue;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return SunriseCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 27,
                height: 27,
                decoration: BoxDecoration(
                  color: Color.alphaBlend(
                    iconColor.withValues(alpha: c.isDark ? .18 : .12),
                    c.surface,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 16, weight: 600),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: SunriseType.label.copyWith(
                      color: c.body,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 9),
          (wrapValue ?? _same)(
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                maxLines: 1,
                style: SunriseType.statValue.copyWith(color: c.ink),
              ),
            ),
          ),
          if (footer != null) ...[const SizedBox(height: 4), footer!],
        ],
      ),
    );
  }
}

Widget _same(Widget w) => w;

/// A small pill of text on a tint ("+৳1,850 this month", "Default", "PRO").
class SunrisePill extends StatelessWidget {
  const SunrisePill({
    super.key,
    required this.label,
    this.color,
    this.background,
    this.gradient,
    this.icon,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    this.fontSize = 12,
  });

  final String label;
  final Color? color;
  final Color? background;
  final Gradient? gradient;
  final IconData? icon;
  final EdgeInsetsGeometry padding;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final fg = color ?? (gradient != null ? c.onFill : c.accentText);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? background ?? c.tintPeach : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(SunriseRadius.chip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 3, color: fg, fill: 1),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: SunriseType.label.copyWith(
                color: fg,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A rounded progress bar that fills once, when it first appears, and glides to
/// any later value.
class ProgressTrack extends StatelessWidget {
  const ProgressTrack({
    super.key,
    required this.value,
    required this.color,
    this.height = 9,
  });

  /// 0 to 1; anything past either end is held there.
  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final target = value.isFinite ? value.clamp(0.0, 1.0) : 0.0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: ColoredBox(
        color: color.withValues(alpha: context.sunrise.isDark ? .2 : .14),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: still ? target : 0, end: target),
            duration: still ? Duration.zero : const Duration(milliseconds: 520),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: v,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(height),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
