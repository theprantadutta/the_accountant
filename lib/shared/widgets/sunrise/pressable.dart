import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_tokens.dart';

/// Scales its child to 0.97 while pressed (120ms) and springs it back on
/// release: the press feedback used everywhere.
///
/// Use it instead of an ink ripple on cards, tiles and buttons. A null [onTap]
/// and [onLongPress] make it inert, with no feedback.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.haptic = false,
    this.scale = .97,
    this.semanticLabel,
    this.behavior = HitTestBehavior.opaque,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Fire a light haptic on tap.
  final bool haptic;
  final double scale;

  /// Announced as a button when set.
  final String? semanticLabel;
  final HitTestBehavior behavior;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  bool get _enabled => widget.onTap != null || widget.onLongPress != null;

  void _set(bool down) {
    if (_down == down || !mounted) return;
    setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    // Press: sinks quickly; release: springs back with a slight overshoot so
    // the tap feels answered rather than just undone.
    final child = AnimatedScale(
      scale: _down ? widget.scale : 1,
      duration: _down ? SunriseMotion.press : const Duration(milliseconds: 260),
      curve: _down ? Curves.easeOut : Curves.easeOutBack,
      child: widget.child,
    );
    if (!_enabled) return child;

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: widget.behavior,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onTap == null
            ? null
            : () {
                if (widget.haptic) HapticFeedback.lightImpact();
                widget.onTap!();
              },
        onLongPress: widget.onLongPress == null
            ? null
            : () {
                _set(false);
                HapticFeedback.selectionClick();
                widget.onLongPress!();
              },
        child: child,
      ),
    );
  }
}
