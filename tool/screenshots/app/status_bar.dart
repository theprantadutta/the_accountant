import 'package:material_ui/material_ui.dart';

/// A status bar with nothing in it but the time, Wi-Fi and a full battery.
class TidyStatusBar extends StatelessWidget {
  const TidyStatusBar({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    final ink = dark ? const Color(0xFFF2F5FF) : const Color(0xFF211D3C);
    final now = DateTime.now();
    // The hour is the real one, so it agrees with "Good afternoon".
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    return IgnorePointer(
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Row(
            children: [
              Text(
                '$hour:41',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14.5,
                  height: 1,
                  fontWeight: FontWeight.w600,
                  color: ink,
                  decoration: TextDecoration.none,
                ),
              ),
              const Spacer(),
              CustomPaint(size: const Size(62, 13), painter: _Icons(ink)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Icons extends CustomPainter {
  _Icons(this.ink);

  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = ink;
    // Signal.
    for (var i = 0; i < 4; i++) {
      final h = 4.0 + i * 2.6;
      canvas.drawRRect(
        RRect.fromLTRBR(
          i * 4.4,
          12 - h,
          i * 4.4 + 3,
          12,
          const Radius.circular(1),
        ),
        fill,
      );
    }
    // Wi-Fi: a wedge cut from three rings.
    final wifi = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round;
    const foot = Offset(29, 11.2);
    for (final r in [9.6, 6.2, 2.8]) {
      canvas.drawArc(
        Rect.fromCircle(center: foot, radius: r),
        -2.32,
        1.5,
        false,
        wifi,
      );
    }
    // Battery.
    canvas
      ..drawRRect(
        RRect.fromLTRBR(41.5, 1.5, 59, 11.5, const Radius.circular(3.2)),
        Paint()
          ..color = ink.withValues(alpha: .45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      )
      ..drawRRect(
        RRect.fromLTRBR(43.2, 3.2, 57.3, 9.8, const Radius.circular(1.8)),
        fill,
      )
      ..drawRRect(
        RRect.fromLTRBR(60, 4.8, 61.4, 8.2, const Radius.circular(.8)),
        Paint()..color = ink.withValues(alpha: .45),
      );
  }

  @override
  bool shouldRepaint(_Icons old) => old.ink != ink;
}
