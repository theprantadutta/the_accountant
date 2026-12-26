import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';

/// The sky at the top of every screen: a pale wash by day; at night, deep
/// indigo with a violet glow in one corner and a blue one in the other.
///
/// [tall] is for tab roots, short for pushed screens. It fills its parent and
/// paints the base colour below the wash, so a screen never shows through to
/// whatever is behind it.
class SunriseBackground extends StatelessWidget {
  const SunriseBackground({super.key, required this.child, this.tall = true});

  final Widget child;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    if (!c.isDark) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: c.base,
          gradient: tall ? c.washTall : c.washShort,
        ),
        child: child,
      );
    }
    final violet = Color.lerp(c.scene.ranges[1], c.base, .3)!;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-.2, -1),
          end: Alignment(.2, 1),
          colors: [Color(0xFF11182F), Color(0xFF0D1222), Color(0xFF0A0F1D)],
          stops: [0, .51, 1],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-1.44, -.96),
            radius: 1.2,
            colors: [
              Color.lerp(
                const Color(0xFF224678),
                c.scene.ranges[2],
                .35,
              )!.withValues(alpha: .55),
              const Color(0x00224678),
            ],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: .95,
              colors: [
                violet.withValues(alpha: .5),
                violet.withValues(alpha: 0),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// A frosted panel: blurred backdrop under a translucent fill.
class SunriseGlass extends StatelessWidget {
  const SunriseGlass({
    super.key,
    required this.child,
    this.color,
    this.radius = BorderRadius.zero,
    this.blur = 20,
    this.border,
  });

  final Widget child;

  /// Defaults to the token `glass` fill.
  final Color? color;
  final BorderRadius radius;
  final double blur;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color ?? context.sunrise.glass,
            borderRadius: radius,
            border: border,
          ),
          child: child,
        ),
      ),
    );
  }
}
