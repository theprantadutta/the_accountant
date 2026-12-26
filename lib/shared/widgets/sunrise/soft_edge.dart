import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise_background.dart';

/// Lets a scrolling page dissolve into the sky at its top edge, rather than be
/// cut off in a straight line under the clock or the title.
///
/// Nothing is faded at rest: the edge softens over the first few pixels of
/// scrolling and sharpens again on the way back.
///
/// On a [SunriseBackground] the page's own sky is painted again over the edge,
/// thinning out downwards. Over anything else the content itself is faded,
/// which looks the same but draws the whole page off screen first: at 90Hz,
/// more than a mid-range phone can do in a frame.
class SoftEdge extends StatefulWidget {
  const SoftEdge({
    super.key,
    required this.child,
    this.inset = 0,
    this.after = 0,
  });

  final Widget child;

  /// How much of the top is kept wholly clear once faded: the status bar, for
  /// a page that scrolls behind it.
  final double inset;

  /// How far to scroll before the edge starts to soften, for a page that opens
  /// on artwork meant to reach the very top.
  final double after;

  @override
  State<SoftEdge> createState() => _SoftEdgeState();
}

class _SoftEdgeState extends State<SoftEdge> {
  final _strength = ValueNotifier<double>(0);

  @override
  void dispose() {
    _strength.dispose();
    super.dispose();
  }

  bool _onScroll(ScrollMetrics metrics, BuildContext? from) {
    // A list whose contents changed says so in the middle of layout, when
    // nothing may be measured yet. The frame's end is soon enough.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted && (from?.mounted ?? false)) _update(metrics, from);
      });
      return false;
    }
    _update(metrics, from);
    return false;
  }

  void _update(ScrollMetrics metrics, BuildContext? from) {
    if (metrics.axis != Axis.vertical || !metrics.hasPixels) return;
    // Only the page itself: not a list under a header of its own, nor a text
    // field that happens to scroll.
    final page = context.findRenderObject();
    final list = from?.findRenderObject();
    if (page is! RenderBox || list is! RenderBox) return;
    if (!page.hasSize || !list.attached || !list.hasSize) return;
    if (list.localToGlobal(Offset.zero, ancestor: page).dy.abs() > 1) {
      return;
    }
    // What lies above the edge: a chat's list is built upwards from its foot.
    final above = metrics.axisDirection == AxisDirection.up
        ? metrics.extentAfter
        : metrics.extentBefore;
    final scrolled = above - widget.after;
    _strength.value = (scrolled / SoftEdgeRender.height).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) =>
      NotificationListener<ScrollMetricsNotification>(
        onNotification: (n) => _onScroll(n.metrics, n.context),
        child: NotificationListener<ScrollNotification>(
          onNotification: (n) => _onScroll(n.metrics, n.context),
          child: _SoftEdge(
            strength: _strength,
            inset: widget.inset,
            colors: context.sunrise,
            child: widget.child,
          ),
        ),
      );
}

class _SoftEdge extends SingleChildRenderObjectWidget {
  const _SoftEdge({
    required this.strength,
    required this.inset,
    required this.colors,
    required super.child,
  });

  final ValueNotifier<double> strength;
  final double inset;

  /// Only to repaint when the sky changes.
  final SunriseColors colors;

  @override
  SoftEdgeRender createRenderObject(BuildContext context) =>
      SoftEdgeRender(strength, inset, colors);

  @override
  void updateRenderObject(BuildContext context, SoftEdgeRender renderObject) =>
      renderObject
        ..strength = strength
        ..inset = inset
        ..colors = colors;
}

class SoftEdgeRender extends RenderProxyBox {
  SoftEdgeRender(this._strength, this._inset, this._colors);

  /// How deep the fade is.
  static const double height = 30;

  ValueNotifier<double> _strength;
  set strength(ValueNotifier<double> value) {
    if (value == _strength) return;
    if (attached) {
      _strength.removeListener(markNeedsPaint);
      value.addListener(markNeedsPaint);
    }
    _strength = value;
    markNeedsPaint();
  }

  double _inset;
  set inset(double value) {
    if (value == _inset) return;
    _inset = value;
    markNeedsPaint();
  }

  SunriseColors _colors;
  set colors(SunriseColors value) {
    if (value == _colors) return;
    _colors = value;
    markNeedsPaint();
  }

  /// The sky right behind the page, or null if something solid lies between.
  SkyRender? _sky() {
    for (RenderObject? at = parent; at != null; at = at.parent) {
      if (at is SkyRender) return at;
      final cover = switch (at) {
        RenderPhysicalModel(:final color) => color,
        RenderPhysicalShape(:final color) => color,
        RenderDecoratedBox(decoration: BoxDecoration(:final color?)) => color,
        _ => null,
      };
      if (cover != null && cover.a > 0) return null;
    }
    return null;
  }

  @override
  bool get alwaysNeedsCompositing => child != null;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _strength.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _strength.removeListener(markNeedsPaint);
    super.detach();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final t = _strength.value;
    // At rest there is no mask to pay for.
    if (t <= 0 || size.isEmpty) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    // Shadows reach past the sides, so the mask does too.
    final area = Rect.fromLTRB(
      -40,
      0,
      size.width + 40,
      math.max(size.height, 1),
    );
    final end = _inset + height;
    // How much of the content shows at each step down: a smooth S, so there is
    // no visible line where the fade begins or ends.
    const shown = [0.0, 0.0, .1, .5, .9, 1.0];
    const steps = [0.0, 0.0, .2, .5, .8, 1.0];
    Shader fade(double top, {required bool keep}) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        for (final a in shown)
          Colors.black.withValues(alpha: keep ? 1 - t * (1 - a) : t * (1 - a)),
      ],
      stops: [
        0,
        for (final step in steps.skip(1)) (_inset + height * step) / end,
      ],
    ).createShader(Rect.fromLTWH(0, top, area.width, end));

    final sky = _sky();
    if (sky != null) {
      layer = null;
      super.paint(context, offset);
      final origin = offset - localToGlobal(Offset.zero, ancestor: sky);
      final strip = Rect.fromLTWH(
        area.left,
        0,
        area.width,
        end,
      ).shift(offset).intersect(origin & sky.size);
      if (strip.isEmpty) return;
      final canvas = context.canvas
        ..save()
        ..clipRect(strip)
        ..saveLayer(strip, Paint());
      sky.paintSky(canvas, origin);
      canvas
        ..drawRect(
          strip,
          Paint()
            ..shader = fade(offset.dy, keep: false)
            ..blendMode = BlendMode.dstIn,
        )
        ..restore()
        ..restore();
      return;
    }

    final mask = (layer as ShaderMaskLayer?) ?? ShaderMaskLayer();
    mask
      ..shader = fade(0, keep: true)
      ..maskRect = area.shift(offset)
      ..blendMode = BlendMode.dstIn;
    layer = mask;
    context.pushLayer(mask, super.paint, offset);
  }
}
