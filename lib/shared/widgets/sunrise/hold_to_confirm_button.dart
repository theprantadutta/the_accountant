import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

/// A destructive button that has to be held: it fills while pressed and acts
/// when full, so nothing is erased by a stray tap. Letting go early drains it.
///
/// For what cannot be taken back. An ordinary delete stays a tap. A screen
/// reader or a keyboard, which cannot hold, confirms with one activation.
class HoldToConfirmButton extends StatefulWidget {
  const HoldToConfirmButton({
    super.key,
    required this.label,
    required this.onConfirmed,
    this.height = 52,
  });

  final String label;
  final VoidCallback onConfirmed;
  final double height;

  static const holdFor = Duration(milliseconds: 1100);

  @override
  State<HoldToConfirmButton> createState() => _HoldToConfirmButtonState();
}

class _HoldToConfirmButtonState extends State<HoldToConfirmButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _held =
      AnimationController(
        vsync: this,
        duration: HoldToConfirmButton.holdFor,
        reverseDuration: SunriseMotion.tab,
        // The fill is the timer itself, so it runs with animations off too.
        animationBehavior: AnimationBehavior.preserve,
      )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _confirm();
      });
  bool _done = false;

  void _confirm() {
    if (_done) return;
    _done = true;
    HapticFeedback.heavyImpact();
    widget.onConfirmed();
  }

  void _press() {
    if (_done) return;
    HapticFeedback.selectionClick();
    _held.forward();
  }

  void _release() {
    if (!_done) _held.reverse();
  }

  @override
  void dispose() {
    _held.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final hint = L10n.of(context).holdToConfirm;

    Widget label(Color color) => Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          widget.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: SunriseType.button.copyWith(color: color),
        ),
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FocusableActionDetector(
          mouseCursor: SystemMouseCursors.click,
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => _confirm(),
            ),
          },
          child: Semantics(
            button: true,
            label: widget.label,
            onTap: _confirm,
            excludeSemantics: true,
            child: Listener(
              behavior: HitTestBehavior.opaque,
              onPointerDown: (_) => _press(),
              onPointerUp: (_) => _release(),
              onPointerCancel: (_) => _release(),
              child: AnimatedBuilder(
                animation: _held,
                builder: (context, _) => Transform.scale(
                  scale: MediaQuery.disableAnimationsOf(context)
                      ? 1
                      : 1 - .025 * Curves.easeOut.transform(_held.value),
                  child: ClipRRect(
                    borderRadius: SunriseRadius.buttonAll,
                    child: SizedBox(
                      height: widget.height,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ColoredBox(color: c.tintRose),
                          label(c.negative),
                          // The filled button, uncovered from the start edge.
                          ClipRect(
                            clipper: _Uncovered(
                              _held.value,
                              Directionality.of(context),
                            ),
                            child: ColoredBox(
                              color: c.negative,
                              child: label(c.onNegative),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        ExcludeSemantics(
          child: Text(
            hint,
            textAlign: TextAlign.center,
            style: SunriseType.caption.copyWith(color: c.muted),
          ),
        ),
      ],
    );
  }
}

class _Uncovered extends CustomClipper<Rect> {
  const _Uncovered(this.fraction, this.direction);

  final double fraction;
  final TextDirection direction;

  @override
  Rect getClip(Size size) => direction == TextDirection.rtl
      ? Rect.fromLTRB(size.width * (1 - fraction), 0, size.width, size.height)
      : Rect.fromLTRB(0, 0, size.width * fraction, size.height);

  @override
  bool shouldReclip(_Uncovered old) =>
      old.fraction != fraction || old.direction != direction;
}
