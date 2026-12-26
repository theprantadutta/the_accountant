import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_accent.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';

/// The mountains in hero cards: a sun over three ridges and a forest by day,
/// a crescent moon and stars at night. Drawn in the colours of the theme in
/// force, so every accent gets its own landscape.
///
/// The drawing is laid out on a 324 × 167 grid and stretched to fit, like the
/// card it sits in; the sun, moon and trees keep their proportions so a wide
/// card never squashes them into ovals.
class AlpineScene extends StatelessWidget {
  const AlpineScene({super.key, this.colors, this.rise = 1});

  /// Defaults to the theme's scene.
  final SceneColors? colors;

  /// 0 → 1: how far the sun or moon has risen into place. Lets a hero card
  /// rise its sun on first appearance.
  final double rise;

  @override
  Widget build(BuildContext context) {
    final scene = colors ?? context.sunrise.scene;
    return RepaintBoundary(
      // The sun sits opposite the words, so it follows the reading direction.
      child: Transform.flip(
        flipX: Directionality.of(context) == TextDirection.rtl,
        child: CustomPaint(
          size: Size.infinite,
          painter: _HeroScenePainter(scene, rise),
        ),
      ),
    );
  }
}

class _HeroScenePainter extends CustomPainter {
  _HeroScenePainter(this.c, this.rise);

  final SceneColors c;
  final double rise;

  static const _w = 324.0;
  static const _h = 167.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final sx = size.width / _w;
    final sy = size.height / _h;
    // Round things scale with the height, which barely varies between cards.
    final u = sy;
    final fill = Paint()..isAntiAlias = true;
    Offset at(double x, double y) => Offset(x * sx, y * sy);
    // Sinks the orb up to 26 grid units while it rises.
    final sink = (1 - rise.clamp(0.0, 1.0)) * 26 * sy;

    Path stretched(void Function(Path p) draw) {
      final p = Path();
      draw(p);
      return p.transform(Matrix4.diagonal3Values(sx, sy, 1).storage);
    }

    if (c.night) {
      _stars(canvas, sx, sy, u);
      canvas.save();
      canvas.translate(0, sink);
      fill.color = c.orb.withValues(alpha: .055);
      canvas.drawCircle(at(259, 49), 34 * u, fill);
      fill.color = c.orb.withValues(alpha: .09);
      canvas.drawCircle(at(259, 49), 27 * u, fill);
      // The crescent, drawn round its own centre so it stays round.
      canvas.save();
      canvas.translate(259 * sx, 49 * sy);
      canvas.scale(u);
      canvas.translate(-259, -49);
      fill.color = c.orb;
      canvas.drawPath(
        Path()
          ..moveTo(265, 28)
          ..arcToPoint(
            const Offset(280, 55),
            radius: const Radius.circular(22),
            largeArc: true,
            clockwise: false,
          )
          ..arcToPoint(const Offset(265, 28), radius: const Radius.circular(19))
          ..close(),
        fill,
      );
      canvas.restore();
      canvas.restore();
      for (final (x, y, r) in const [(213.0, 35.0, 6.0), (298.0, 22.0, 4.0)]) {
        canvas.save();
        canvas.translate(x * sx, y * sy);
        canvas.scale(u * r / 6);
        canvas.drawPath(
          Path()
            ..moveTo(0, -6)
            ..lineTo(1.2, -1.2)
            ..lineTo(6, 0)
            ..lineTo(1.2, 1.2)
            ..lineTo(0, 6)
            ..lineTo(-1.2, 1.2)
            ..lineTo(-6, 0)
            ..lineTo(-1.2, -1.2)
            ..close(),
          fill,
        );
        canvas.restore();
      }

      fill.color = c.snow.withValues(alpha: .32);
      canvas.drawPath(
        stretched(
          (p) =>
              _rel(p, 178, 90, const [
                  23, -12, 19, 7, 13, -7, 13, 2, 41, -13, 12, 4, 25, -12, //
                ])
                ..lineTo(_w, _h)
                ..lineTo(160, _h)
                ..close(),
        ),
        fill,
      );
      fill.color = c.ranges[0];
      canvas.drawPath(
        stretched(
          (p) =>
              _rel(p, 0, 117, const [
                  46,
                  -8,
                  59,
                  19,
                  48,
                  -14,
                  35,
                  -22,
                  9,
                  2,
                  21,
                  -18,
                  6,
                  3,
                  9,
                  -7, //
                  29, 19, 25, -15, 8, 2, 29, -16,
                ])
                ..lineTo(_w, _h)
                ..lineTo(0, _h)
                ..close(),
        ),
        fill,
      );
      fill.color = c.snow;
      canvas.drawPath(
        stretched(
          (p) => _rel(p, 184, 95, const [
            13, -5, 21, -14, 6, 3, 9, -7, 22, 15, -21, -9, -3, 5, -9, -1, //
            -10, 6, 3, -6, -14, 12, -4, -1,
          ])..close(),
        ),
        fill,
      );
      fill.color = c.ranges[1];
      canvas.drawPath(
        stretched(
          (p) => p
            ..moveTo(0, 112)
            ..quadraticBezierTo(42, 105, 104, 131)
            ..lineTo(156, 139)
            ..lineTo(195, 115)
            ..lineTo(207, 113)
            ..lineTo(233, 96)
            ..lineTo(242, 98)
            ..lineTo(284, 77)
            ..lineTo(294, 82)
            ..lineTo(324, 67)
            ..lineTo(_w, _h)
            ..lineTo(0, _h)
            ..close(),
        ),
        fill,
      );
      fill.color = c.ranges[2];
      canvas.drawPath(
        stretched(
          (p) => p
            ..moveTo(0, 122)
            ..quadraticBezierTo(49, 136, 99, 138)
            ..lineTo(128, 150)
            ..quadraticBezierTo(198, 132, 230, 113)
            ..quadraticBezierTo(262, 94, 324, 92)
            ..lineTo(_w, _h)
            ..lineTo(0, _h)
            ..close(),
        ),
        fill,
      );
      fill.color = c.ranges[3];
      canvas.drawPath(
        stretched(
          (p) => p
            ..moveTo(0, 130)
            ..quadraticBezierTo(77, 139, 127, 163)
            ..lineTo(175, 152)
            ..lineTo(197, 142)
            ..lineTo(211, 141)
            ..lineTo(230, 132)
            ..lineTo(268, 122)
            ..lineTo(324, 99)
            ..lineTo(_w, _h)
            ..lineTo(0, _h)
            ..close(),
        ),
        fill,
      );
      fill.color = c.trees;
      canvas.drawPath(
        stretched(
          (p) => p
            ..moveTo(0, 145)
            ..lineTo(85, 167)
            ..lineTo(174, 167)
            ..lineTo(324, 126)
            ..lineTo(_w, _h)
            ..lineTo(0, _h)
            ..close(),
        ),
        fill,
      );
      for (var i = 0; i < 45; i++) {
        final x = i < 10 ? i * 4.6 : 177 + (i - 10) * 4.4;
        final y = i < 10 ? 147 + i * 1.2 : 168 - (x - 177) * .27;
        final h =
            (i < 10 ? 17 : 10 + (x - 177) * .27) *
            (.65 + math.cos(i * 9.8) * .33);
        _tree(canvas, x * sx, y * sy, h / 30 * u, fill);
      }
      return;
    }

    // Day.
    fill.color = c.orb;
    canvas.drawCircle(at(258, 60) + Offset(0, sink), 29 * u, fill);
    fill.color = c.ranges[0];
    canvas.drawPath(
      stretched(
        (p) => p
          ..moveTo(0, 129)
          ..lineTo(95, 104)
          ..lineTo(127, 115)
          ..lineTo(200, 79)
          ..lineTo(224, 88)
          ..lineTo(277, 62)
          ..lineTo(330, 80)
          ..lineTo(330, _h)
          ..lineTo(0, _h)
          ..close(),
      ),
      fill,
    );
    fill.color = c.ranges[1];
    canvas.drawPath(
      stretched(
        (p) => p
          ..moveTo(0, 129)
          ..quadraticBezierTo(58, 125, 119, 148)
          ..quadraticBezierTo(202, 117, 238, 110)
          ..quadraticBezierTo(274, 103, 330, 71)
          ..lineTo(330, _h)
          ..lineTo(0, _h)
          ..close(),
      ),
      fill,
    );
    fill.color = c.ranges[2];
    canvas.drawPath(
      stretched(
        (p) => p
          ..moveTo(0, 119)
          ..quadraticBezierTo(81, 130, 164, 163)
          ..quadraticBezierTo(247, 124, 330, 103)
          ..lineTo(330, _h)
          ..lineTo(0, _h)
          ..close(),
      ),
      fill,
    );
    fill.color = c.trees;
    canvas.drawPath(
      stretched(
        (p) => p
          ..moveTo(0, 143)
          ..lineTo(132, 170)
          ..lineTo(330, 170)
          ..lineTo(330, 121)
          ..quadraticBezierTo(277, 143, 199, 157)
          ..lineTo(170, 170)
          ..lineTo(0, 170)
          ..close(),
      ),
      fill,
    );
    for (var i = 0; i < 36; i++) {
      final x = i < 9 ? i * 6.0 : 186 + (i - 9) * 5.4;
      final h =
          (i < 9 ? 13 : 12 + (x - 186) * .24) * (.6 + math.cos(i * 13.8) * .42);
      final y = i < 9 ? 146 + i * 1.2 : 166 - (x - 186) * .26;
      _tree(canvas, x * sx, y * sy, h / 30 * u, fill, wide: true);
    }
    // On a short banner they would fly into its title.
    if (size.height < 125) return;
    final birds = Paint()
      ..color = c.birds
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1 * u
      ..strokeCap = StrokeCap.round;
    canvas.save();
    canvas.translate(183 * sx, 46 * sy);
    canvas.scale(u);
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..relativeQuadraticBezierTo(4, -1, 6, 3)
        ..relativeQuadraticBezierTo(2, -5, 6, -5)
        ..relativeMoveTo(6, -7)
        ..relativeQuadraticBezierTo(3, 0, 4, 2)
        ..relativeQuadraticBezierTo(1, -4, 5, -4),
      birds,
    );
    canvas.restore();
  }

  void _stars(Canvas canvas, double sx, double sy, double u) {
    final p = Paint();
    for (var i = 0; i < 42; i++) {
      final x = 135 + (i * 79) % 187;
      final y = 3 + ((i * 37 + i * i * 7) % 78);
      if (math.pow(x - 259, 2) + math.pow(y - 49, 2) < 730 ||
          (y > 38 && x < 207)) {
        continue;
      }
      p.color = const Color(0xFFFFFFFF).withValues(alpha: .35 + i % 5 * .14);
      canvas.drawCircle(
        Offset(x * sx, y * sy),
        (i % 6 == 0 ? 1.1 : .62) * u,
        p,
      );
    }
  }

  static Path _rel(Path p, double x, double y, List<double> steps) {
    p.moveTo(x, y);
    for (var i = 0; i + 1 < steps.length; i += 2) {
      p.relativeLineTo(steps[i], steps[i + 1]);
    }
    return p;
  }

  @override
  bool shouldRepaint(_HeroScenePainter old) => old.c != c || old.rise != rise;
}

/// One fir, standing on ([x], [y]) and [scale] times 30 units tall.
void _tree(
  Canvas canvas,
  double x,
  double y,
  double scale,
  Paint fill, {
  bool wide = false,
}) {
  canvas.save();
  canvas.translate(x, y);
  canvas.scale(scale);
  canvas.drawPath(wide ? _wideFir : _fir, fill);
  canvas.restore();
}

final Path _wideFir = Path()
  ..moveTo(0, -32)
  ..lineTo(-5, -17)
  ..lineTo(-2, -17)
  ..lineTo(-8, -8)
  ..lineTo(-4, -8)
  ..lineTo(-9, 2)
  ..lineTo(9, 2)
  ..lineTo(4, -8)
  ..lineTo(8, -8)
  ..lineTo(2, -17)
  ..lineTo(5, -17)
  ..close();

final Path _fir = Path()
  ..moveTo(0, -32)
  ..lineTo(-4, -19)
  ..lineTo(-2, -20)
  ..lineTo(-7, -10)
  ..lineTo(-4, -11)
  ..lineTo(-9, 3)
  ..lineTo(9, 3)
  ..lineTo(4, -11)
  ..lineTo(7, -10)
  ..lineTo(2, -20)
  ..lineTo(4, -19)
  ..close();

/// A theme drawn as a tiny peak: the round swatch on Appearance.
class AlpinePeak extends StatelessWidget {
  const AlpinePeak({
    super.key,
    required this.accent,
    required this.night,
    this.size = 34,
  });

  final SunriseAccent accent;
  final bool night;
  final double size;

  @override
  Widget build(BuildContext context) => ClipOval(
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _PeakPainter(accent, night)),
    ),
  );
}

class _PeakPainter extends CustomPainter {
  _PeakPainter(this.accent, this.night);

  final SunriseAccent accent;
  final bool night;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 48, size.height / 48);
    final p = Paint();
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 48, 48),
      p..color = night ? accent.forest : accent.sky,
    );
    p.color = const Color(0xFFFFF8DF);
    if (night) {
      canvas.drawPath(
        Path()
          ..moveTo(35, 6)
          ..arcToPoint(
            const Offset(40, 16),
            radius: const Radius.circular(7.5),
            largeArc: true,
            clockwise: false,
          )
          ..arcToPoint(const Offset(35, 6), radius: const Radius.circular(7))
          ..close(),
        p,
      );
    } else {
      canvas.drawCircle(const Offset(33, 14), 7, p);
    }
    canvas.drawPath(
      Path()
        ..moveTo(0, 24)
        ..lineTo(12, 16)
        ..lineTo(20, 22)
        ..lineTo(27, 18)
        ..lineTo(37, 25)
        ..lineTo(48, 16)
        ..lineTo(48, 48)
        ..lineTo(0, 48)
        ..close(),
      p..color = accent.ridge,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, 25)
        ..quadraticBezierTo(16, 27, 29, 35)
        ..lineTo(48, 23)
        ..lineTo(48, 48)
        ..lineTo(0, 48)
        ..close(),
      p..color = accent.forest.withValues(alpha: .52),
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, 30)
        ..quadraticBezierTo(14, 38, 24, 36)
        ..lineTo(40, 29)
        ..lineTo(48, 28)
        ..lineTo(48, 48)
        ..lineTo(0, 48)
        ..close(),
      p..color = accent.forest,
    );
  }

  @override
  bool shouldRepaint(_PeakPainter old) =>
      old.accent != accent || old.night != night;
}

/// The sky behind the full mountain range: lavender to peach by day, deep
/// indigo at night, with a glow where the sun or moon sits.
BoxDecoration alpineSky(bool night) => BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: night
        ? const [Color(0xFF101736), Color(0xFF303571), Color(0xFF7262BF)]
        : const [Color(0xFFD5D2FF), Color(0xFFF6E4FA), Color(0xFFFFD5C3)],
    stops: const [0, .52, .75],
  ),
);

/// The tall landscape behind the splash and the Premium header: a range of
/// snow peaks, firs on both slopes and, unless [compact], a lake that mirrors
/// the sun or moon.
class AlpineRange extends StatelessWidget {
  const AlpineRange({
    super.key,
    required this.night,
    this.compact = false,
    this.rise = 1,
  });

  final bool night;
  final bool compact;

  /// 0 → 1, as on [AlpineScene].
  final double rise;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: Size.infinite,
      painter: _RangePainter(night, compact, rise),
    ),
  );
}

class _RangePainter extends CustomPainter {
  _RangePainter(this.night, this.compact, this.rise);

  final bool night;
  final bool compact;
  final double rise;

  static const _dayColors = [
    Color(0xFFD5B5F4),
    Color(0xFFA797E6),
    Color(0xFFFFF4EB),
    Color(0xFFCBC7FF),
    Color(0xFF887CDA),
    Color(0xFF6559BA),
    Color(0xFF493C92),
    Color(0xFF282359),
    Color(0xFFF6D3DD),
    Color(0xFF8684E6),
    Color(0xFFFFF8D5),
  ];
  static const _nightColors = [
    Color(0xFF9384DB),
    Color(0xFF514DA0),
    Color(0xFFD1CAFA),
    Color(0xFF797BD1),
    Color(0xFF3D438F),
    Color(0xFF272D68),
    Color(0xFF141D48),
    Color(0xFF0A122D),
    Color(0xFF7776CC),
    Color(0xFF1F2967),
    Color(0xFFFFEFCE),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final c = night ? _nightColors : _dayColors;
    final vh = compact ? 216.0 : 420.0;
    final sx = size.width / 358;
    final sy = size.height / vh;
    var seed = 247;
    double rand() {
      seed = seed * 16807 % 2147483647;
      return seed / 2147483647;
    }

    final m = Matrix4.diagonal3Values(sx, sy, 1).storage;
    final p = Paint()..isAntiAlias = true;
    void poly(Color color, List<double> pts, {bool close = true}) {
      final path = Path()..moveTo(pts[0], pts[1]);
      for (var i = 2; i + 1 < pts.length; i += 2) {
        path.lineTo(pts[i], pts[i + 1]);
      }
      if (close) path.close();
      canvas.drawPath(path.transform(m), p..color = color);
    }

    void grove(
      double x,
      double y,
      double w,
      double h,
      int n,
      Color color,
      double dy,
    ) {
      p.color = color;
      for (var i = 0; i < n; i++) {
        final f = i / n;
        final s = h * (.31 + .75 * rand()) * (1 - f * .68);
        canvas.save();
        canvas.translate((x + w * f) * sx, (y + dy * f) * sy);
        canvas.scale(s / 100 * sy);
        canvas.drawPath(_bigFir, p);
        canvas.restore();
      }
    }

    // The sun or moon, with its halo. On the compact header it sits further
    // right and is squeezed, as the range there is too.
    canvas.save();
    if (compact) {
      canvas.translate(147 * sx, -6 * sy);
      canvas.scale(.54, 1);
    }
    final sink = (1 - rise.clamp(0.0, 1.0)) * 40 * sy;
    canvas.translate(0, sink);
    final sun = Offset(262 * sx, 59 * sy);
    final u = sy;
    p.color = c[10].withValues(alpha: .1);
    canvas.drawCircle(sun, 54 * u, p);
    p.color = c[10].withValues(alpha: .17);
    canvas.drawCircle(sun, 41 * u, p);
    p.color = c[10];
    if (night) {
      canvas.save();
      canvas.translate(sun.dx, sun.dy);
      canvas.scale(u);
      canvas.drawPath(
        Path()
          ..moveTo(7, -30)
          ..arcToPoint(
            const Offset(29, 10),
            radius: const Radius.circular(31),
            largeArc: true,
            clockwise: false,
          )
          ..arcToPoint(const Offset(7, -30), radius: const Radius.circular(29))
          ..close(),
        p,
      );
      canvas.restore();
    } else {
      canvas.drawCircle(sun, 31 * u, p);
    }
    canvas.restore();

    if (night) {
      for (var i = 0; i < 48; i++) {
        final x = (rand() * 358).floorToDouble();
        final y = (rand() * (compact ? 39 : 90) + (compact ? 14 : 0))
            .floorToDouble();
        final r = rand() > .8 ? 1.3 : .65;
        p.color = const Color(0xB8FFFFFF);
        canvas.drawCircle(Offset(x * sx, y * sy), r * u, p);
      }
    } else {
      final birds = Paint()
        ..color = const Color(0xFF64529C)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6 * u
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(
        (Path()
              ..moveTo(45, 61)
              ..relativeQuadraticBezierTo(7, -3, 11, 3)
              ..relativeQuadraticBezierTo(4, -7, 12, -6)
              ..relativeMoveTo(14, -16)
              ..relativeQuadraticBezierTo(6, -2, 9, 3)
              ..relativeQuadraticBezierTo(3, -6, 9, -5)
              ..relativeMoveTo(7, 20)
              ..relativeQuadraticBezierTo(4, -1, 6, 2)
              ..relativeQuadraticBezierTo(2, -4, 6, -3))
            .transform(m),
        birds,
      );
    }

    poly(c[0], const [
      0, 91, 31, 78, 61, 90, 89, 71, 119, 92, 169, 82, 213, 114, 248, 88, //
      265, 96, 311, 58, 358, 86, 358, 236, 0, 236,
    ]);
    poly(c[1], const [
      0, 91, 56, 113, 94, 86, 111, 100, 155, 69, 170, 71, 197, 38, 216, 64, //
      229, 68, 258, 104, 310, 84, 358, 103, 358, 233, 0, 233,
    ]);
    poly(c[2], const [
      128, 89, 155, 69, 170, 71, 197, 38, 216, 64, 229, 68, 251, 96, 218, 78, //
      220, 90, 202, 74, 201, 85, 190, 69, 160, 92, 163, 78,
    ]);
    poly(c[3], const [
      197, 38, 216, 64, 229, 68, 251, 96, 220, 79, 220, 90, 203, 74, 202, 85, //
      196, 63, 184, 69,
    ]);
    poly(c[4], const [
      0, 97, 38, 120, 66, 116, 117, 148, 166, 124, 193, 125, 249, 104, //
      263, 108, 316, 73, 358, 94, 358, 236, 0, 236,
    ]);
    canvas.drawPath(
      (Path()
            ..moveTo(0, 109)
            ..quadraticBezierTo(48, 114, 118, 163)
            ..lineTo(194, 193)
            ..quadraticBezierTo(235, 146, 296, 134)
            ..lineTo(358, 103)
            ..lineTo(358, 237)
            ..lineTo(0, 237)
            ..close())
          .transform(m),
      p..color = c[5],
    );
    poly(c[6], const [0, 136, 45, 151, 90, 180, 133, 191, 213, 225, 0, 225]);
    poly(c[6], const [
      358, 133, 325, 148, 297, 178, 240, 201, 211, 225, 358, 225, //
    ]);
    grove(0, 139, 130, 28, 42, c[6], 59);
    grove(358, 139, -117, 31, 34, c[6], 67);

    if (!compact) {
      canvas.drawRect(
        Rect.fromLTWH(0, 224 * sy, size.width, 196 * sy),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c[8], c[9]],
          ).createShader(Rect.fromLTWH(0, 224 * sy, size.width, 196 * sy)),
      );
      // Light on the water under the sun or moon.
      for (var i = 0; i < 92; i++) {
        final x = (256 + (rand() - .5) * (25 + i * 1.35)).floorToDouble();
        final y = 225 + i * 1.54;
        final w = 2 + (rand() * 24).floorToDouble();
        p.color = c[10].withValues(alpha: .16 + rand() * .5);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x * sx, y * sy, w * sx, 1.3 * sy),
            Radius.circular(.6 * sy),
          ),
          p,
        );
      }
    }

    poly(c[6], const [0, 191, 117, 208, 183, 230, 0, 245]);
    poly(c[6], const [358, 183, 311, 198, 255, 219, 217, 228, 358, 239]);
    grove(0, 195, 128, 65, 34, c[6], 20);
    grove(358, 196, -102, 62, 32, c[6], 25);

    if (!compact) {
      poly(c[6], const [0, 233, 54, 247, 105, 272, 155, 284, 0, 297]);
      poly(c[6], const [358, 239, 293, 255, 248, 267, 358, 277]);
      grove(0, 245, 113, 73, 39, c[6], 35);
      grove(358, 241, -90, 51, 32, c[6], 26);
      canvas.drawPath(
        (Path()
              ..moveTo(0, 271)
              ..quadraticBezierTo(83, 319, 114, 371)
              ..lineTo(190, 408)
              ..lineTo(259, 368)
              ..lineTo(358, 313)
              ..lineTo(358, 421)
              ..lineTo(0, 421)
              ..close())
            .transform(m),
        p..color = c[7],
      );
      grove(0, 302, 168, 155, 42, c[7], 113);
      grove(358, 334, -125, 125, 36, c[7], 60);
    }
  }

  @override
  bool shouldRepaint(_RangePainter old) =>
      old.night != night || old.compact != compact || old.rise != rise;
}

final Path _bigFir = () {
  const pts = [
    0, -100, -7, -75, -4, -77, -12, -57, -7, -59, -17, -39, -11, -42, -22, //
    -19, -15, -23, -27, -2, -3, -6, -3, 8, 3, 8, 3, -6, 27, -2, 15, -23, 22, //
    -19, 11, -42, 17, -39, 7, -59, 12, -57, 4, -77, 7, -75,
  ];
  final p = Path()..moveTo(0, -100);
  for (var i = 2; i + 1 < pts.length; i += 2) {
    p.lineTo(pts[i].toDouble(), pts[i + 1].toDouble());
  }
  return p..close();
}();
