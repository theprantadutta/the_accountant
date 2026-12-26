import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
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
  Widget build(BuildContext context) => _Sky(
    coats: _coats(context.sunrise),
    configuration: createLocalImageConfiguration(context),
    child: child,
  );

  /// Back to front.
  List<BoxDecoration> _coats(SunriseColors c) {
    if (!c.isDark) {
      return [
        BoxDecoration(color: c.base, gradient: tall ? c.washTall : c.washShort),
      ];
    }
    final violet = Color.lerp(c.scene.ranges[1], c.base, .3)!;
    return [
      const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-.2, -1),
          end: Alignment(.2, 1),
          colors: [Color(0xFF11182F), Color(0xFF0D1222), Color(0xFF0A0F1D)],
          stops: [0, .51, 1],
        ),
      ),
      BoxDecoration(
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
      BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: .95,
          colors: [violet.withValues(alpha: .5), violet.withValues(alpha: 0)],
        ),
      ),
    ];
  }
}

class _Sky extends SingleChildRenderObjectWidget {
  const _Sky({
    required this.coats,
    required this.configuration,
    required super.child,
  });

  final List<BoxDecoration> coats;
  final ImageConfiguration configuration;

  @override
  SkyRender createRenderObject(BuildContext context) =>
      SkyRender(coats, configuration);

  @override
  void updateRenderObject(BuildContext context, SkyRender renderObject) =>
      renderObject
        ..coats = coats
        ..configuration = configuration;
}

/// Paints a [SunriseBackground]. Its own render object so that something on
/// the page can paint a piece of the same sky again; see [paintSky].
class SkyRender extends RenderProxyBox {
  SkyRender(this._coats, this._configuration);

  List<BoxDecoration> _coats;
  set coats(List<BoxDecoration> value) {
    if (listEquals(value, _coats)) return;
    _coats = value;
    _drop();
    markNeedsPaint();
  }

  ImageConfiguration _configuration;
  set configuration(ImageConfiguration value) {
    if (value == _configuration) return;
    _configuration = value;
    markNeedsPaint();
  }

  List<BoxPainter>? _painters;

  void _drop() {
    for (final painter in _painters ?? const <BoxPainter>[]) {
      painter.dispose();
    }
    _painters = null;
  }

  /// The whole sky, with this box's top left corner at [origin]. Clip first to
  /// get a part of it.
  void paintSky(Canvas canvas, Offset origin) {
    final painters = _painters ??= [
      for (final coat in _coats) coat.createBoxPainter(),
    ];
    final filled = _configuration.copyWith(size: size);
    for (final painter in painters) {
      painter.paint(canvas, origin, filled);
    }
  }

  @override
  bool hitTestSelf(Offset position) => true;

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!size.isEmpty) paintSky(context.canvas, offset);
    super.paint(context, offset);
  }

  @override
  void detach() {
    _drop();
    super.detach();
  }

  @override
  void dispose() {
    _drop();
    super.dispose();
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
