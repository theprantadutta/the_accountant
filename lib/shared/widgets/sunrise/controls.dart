import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_colors.dart';
import 'package:the_accountant/core/themes/sunrise/sunrise_tokens.dart';
import 'package:the_accountant/shared/widgets/sunrise/pressable.dart';

/// A filter chip: ink when active, surface with muted text when idle.
class SunriseChip extends StatelessWidget {
  const SunriseChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.outlined = false,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  /// A transparent chip with a border (secondary suggestion chips).
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final fg = selected ? c.chipActiveFg : c.muted;
    return Pressable(
      onTap: onTap == null
          ? null
          : () {
              HapticFeedback.selectionClick();
              onTap!();
            },
      child: AnimatedContainer(
        duration: SunriseMotion.press,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? c.chipActiveBg
              : outlined
              ? Colors.transparent
              : c.surface,
          borderRadius: BorderRadius.circular(SunriseRadius.chip),
          border: Border.all(
            color: selected ? Colors.transparent : c.tabBarBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: fg, fill: selected ? 1 : 0),
              const SizedBox(width: 6),
            ],
            // Shrinks with an ellipsis rather than overflowing a narrow row.
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: SunriseType.label.copyWith(color: fg, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One option of a [SunriseSegmented].
class SegmentOption<T> {
  const SegmentOption(this.value, this.label, {this.locked = false, this.icon});

  final T value;
  final String label;

  /// Shows a lock after the label (premium-only periods).
  final bool locked;

  /// An optional icon before the label.
  final IconData? icon;
}

/// The segmented control: a soft track with a sliding accent pill.
///
/// [onGradient] is the variant on a coloured header: a translucent white
/// track, a white pill and accent text.
///
/// Motion (tab pill glide): the pill's leading edge leaves first and the
/// trailing edge follows, driven by the tap, so the pill stretches toward the
/// new option and then contracts onto it with a slight settle. With reduced
/// motion the pill moves without stretching.
class SunriseSegmented<T> extends StatefulWidget {
  const SunriseSegmented({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.onGradient = false,
    this.height = 44,
  });

  final List<SegmentOption<T>> options;
  final T value;
  final ValueChanged<T> onChanged;
  final bool onGradient;
  final double height;

  @override
  State<SunriseSegmented<T>> createState() => _SunriseSegmentedState<T>();
}

class _SunriseSegmentedState<T> extends State<SunriseSegmented<T>>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glide = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
    value: 1,
  );
  late int _from = _index;
  late int _to = _index;

  int get _index =>
      widget.options.indexWhere((o) => o.value == widget.value).clamp(0, 99);

  @override
  void didUpdateWidget(SunriseSegmented<T> old) {
    super.didUpdateWidget(old);
    final next = _index;
    if (next != _to) {
      _from = _to;
      _to = next;
      _glide.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _glide.dispose();
    super.dispose();
  }

  static const _lead = Interval(0, .7, curve: Curves.easeOutCubic);
  static const _trail = Interval(.28, 1, curve: Curves.easeOutBack);

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final index = _index;
    final onGradient = widget.onGradient;
    final options = widget.options;
    final track = onGradient
        ? Colors.white.withValues(alpha: .22)
        : (c.isDark ? const Color(0x99090F21) : c.ink.withValues(alpha: .07));
    final thumb = onGradient ? Colors.white : c.chipActiveBg;
    final activeFg = onGradient ? c.accent : c.chipActiveFg;
    final idleFg = onGradient ? Colors.white : c.muted;
    final still = MediaQuery.disableAnimationsOf(context);

    return Container(
      height: widget.height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: track,
        borderRadius: BorderRadius.circular(SunriseRadius.segmented),
        border: c.isDark && !onGradient
            ? Border.all(color: const Color(0x25B4C7FF))
            : null,
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth / options.length;
          final rtl = Directionality.of(context) == TextDirection.rtl;
          return Stack(
            children: [
              AnimatedBuilder(
                animation: _glide,
                builder: (context, _) {
                  final t = _glide.value;
                  final forward = _to >= _from;
                  final a = still ? t : _lead.transform(t);
                  final b = still ? t : _trail.transform(t);
                  // In layout order: the edge nearer the destination leads.
                  final start = (_from + (_to - _from) * (forward ? b : a)) * w;
                  final end =
                      (_from + 1 + (_to - _from) * (forward ? a : b)) * w;
                  final left = math.min(start, end - 8);
                  return Positioned(
                    left: rtl ? null : left,
                    right: rtl ? left : null,
                    top: 0,
                    bottom: 0,
                    width: math.max(8, end - left),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: thumb,
                        gradient: onGradient || !c.isDark
                            ? null
                            : c.gradientShort,
                        borderRadius: BorderRadius.circular(
                          SunriseRadius.segmentedItem,
                        ),
                        boxShadow: onGradient
                            ? null
                            : [
                                BoxShadow(
                                  offset: const Offset(0, 3),
                                  blurRadius: 10,
                                  spreadRadius: -4,
                                  color: c.glow.withValues(alpha: .45),
                                ),
                              ],
                      ),
                    ),
                  );
                },
              ),
              Row(
                children: [
                  for (var i = 0; i < options.length; i++)
                    Expanded(
                      child: Semantics(
                        selected: i == index,
                        button: true,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (options[i].value == widget.value) return;
                            HapticFeedback.selectionClick();
                            widget.onChanged(options[i].value);
                          },
                          child: Center(
                            child: AnimatedDefaultTextStyle(
                              duration: SunriseMotion.tab,
                              style: SunriseType.label.copyWith(
                                fontSize: 14,
                                fontWeight: i == index
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: i == index ? activeFg : idleFg,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (options[i].icon != null) ...[
                                    TweenAnimationBuilder<Color?>(
                                      tween: ColorTween(
                                        end: i == index ? activeFg : idleFg,
                                      ),
                                      duration: SunriseMotion.tab,
                                      builder: (context, color, _) => Icon(
                                        options[i].icon,
                                        size: 17,
                                        color: color,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                  ],
                                  Flexible(
                                    // Shrinks: some languages' words are
                                    // twice as long.
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          options[i].label,
                                          maxLines: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (options[i].locked) ...[
                                    const SizedBox(width: 4),
                                    Icon(
                                      Symbols.lock_rounded,
                                      size: 15,
                                      color: i == index ? activeFg : idleFg,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The Sunrise switch: 46×28, gradient track when on.
class SunriseToggle extends StatelessWidget {
  const SunriseToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  // Toggle squash: the knob leads, stretching sideways as it travels (driven
  // by the tap), and lands round again at the far end. Reduced motion keeps
  // the slide and drops the stretch.
  static const double _w = 46, _h = 28, _pad = 3, _knob = 22;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final enabled = onChanged != null;
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      toggled: value,
      enabled: enabled,
      label: semanticLabel,
      child: GestureDetector(
        onTap: enabled
            ? () {
                HapticFeedback.selectionClick();
                onChanged!(!value);
              }
            : null,
        child: Opacity(
          opacity: enabled ? 1 : .5,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: value ? 1 : 0),
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            builder: (context, t, _) {
              final stretch = still ? 0.0 : math.sin(math.pi * t) * 9;
              final knobW = _knob + stretch;
              final travel = _w - _pad * 2 - knobW;
              final rtl = Directionality.of(context) == TextDirection.rtl;
              final x = (rtl ? 1 - t : t) * travel;
              return Container(
                width: _w,
                height: _h,
                padding: const EdgeInsets.all(_pad),
                decoration: BoxDecoration(
                  color: Color.lerp(c.toggleOff, c.accent, t),
                  borderRadius: BorderRadius.circular(_h / 2),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: x,
                      top: 0,
                      width: knobW,
                      height: _knob,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(11)),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x33140F2E),
                              blurRadius: 4,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Search box: height 46, radius 14, surface fill.
class SunriseSearchField extends StatelessWidget {
  const SunriseSearchField({
    super.key,
    required this.hint,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.autofocus = false,
    this.onClear,
  });

  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final bool autofocus;

  /// Shown as an × when the field has text.
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final field = TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      style: SunriseType.body.copyWith(color: c.ink),
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        prefixIcon: Icon(Symbols.search_rounded, color: c.subtle, size: 22),
        prefixIconConstraints: const BoxConstraints(minWidth: 48),
        suffixIcon: controller == null || onClear == null
            ? null
            : ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller!,
                builder: (_, v, _) => v.text.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        icon: Icon(
                          Symbols.close_rounded,
                          color: c.subtle,
                          size: 20,
                        ),
                        onPressed: onClear,
                      ),
              ),
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        border: OutlineInputBorder(
          borderRadius: SunriseRadius.inputAll,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: SunriseRadius.inputAll,
          borderSide: BorderSide(color: c.tabBarBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: SunriseRadius.inputAll,
          borderSide: BorderSide(color: c.accent, width: 1.5),
        ),
      ),
    );
    return SizedBox(height: 47, child: field);
  }
}

/// A labelled text input (height 52, radius 14, accent border when focused).
class SunriseTextField extends StatelessWidget {
  const SunriseTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.icon,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.obscureText = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.enabled = true,
    this.autofocus = false,
    this.suffix,
    this.focusNode,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.readOnly = false,
    this.onTap,
    this.initialValue,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? icon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool enabled;
  final bool autofocus;
  final Widget? suffix;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final bool readOnly;
  final VoidCallback? onTap;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              label!,
              style: SunriseType.label.copyWith(color: c.muted),
            ),
          ),
        TextFormField(
          controller: controller,
          initialValue: initialValue,
          focusNode: focusNode,
          enabled: enabled,
          autofocus: autofocus,
          readOnly: readOnly,
          onTap: onTap,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          autofillHints: autofillHints,
          inputFormatters: inputFormatters,
          maxLines: obscureText ? 1 : maxLines,
          minLines: minLines,
          maxLength: maxLength,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          validator: validator,
          style: SunriseType.body.copyWith(color: c.ink),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon == null
                ? null
                : Icon(icon, size: 22, color: c.subtle),
            suffixIcon: suffix,
            counterText: '',
          ),
        ),
      ],
    );
  }
}

/// Primary (gradient), secondary (surface) or destructive (negative) button.
enum SunriseButtonStyle { primary, secondary, destructive, ghost }

class SunriseButton extends StatelessWidget {
  const SunriseButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = SunriseButtonStyle.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.height = 54,
  });

  const SunriseButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.height = 52,
  }) : style = SunriseButtonStyle.secondary;

  const SunriseButton.destructive({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.height = 52,
  }) : style = SunriseButtonStyle.destructive;

  final String label;
  final VoidCallback? onPressed;
  final SunriseButtonStyle style;
  final IconData? icon;
  final bool loading;
  final bool expand;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    final enabled = onPressed != null && !loading;
    final (
      Color? bg,
      Gradient? grad,
      Color fg,
      List<BoxShadow>? shadow,
    ) = switch (style) {
      SunriseButtonStyle.primary when onPressed == null => (
        c.toggleOff,
        null,
        c.faint,
        null,
      ),
      SunriseButtonStyle.primary => (
        null,
        c.gradient,
        c.onFill,
        enabled ? c.buttonShadow : null,
      ),
      SunriseButtonStyle.secondary => (c.surface, null, c.ink, c.cardShadow),
      SunriseButtonStyle.destructive => (c.negative, null, c.onNegative, null),
      SunriseButtonStyle.ghost => (
        Colors.transparent,
        null,
        c.accentText,
        null,
      ),
    };

    final content = loading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.4, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: fg, fill: 1),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: SunriseType.button.copyWith(color: fg),
                ),
              ),
            ],
          );

    final button = AnimatedOpacity(
      duration: SunriseMotion.press,
      opacity: onPressed == null && style != SunriseButtonStyle.primary
          ? .5
          : 1,
      child: Container(
        height: height,
        width: expand ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: bg,
          gradient: grad,
          borderRadius: SunriseRadius.buttonAll,
          // Or it would vanish on a card of its own colour.
          border: style == SunriseButtonStyle.secondary
              ? Border.all(color: c.tabBarBorder)
              : null,
          boxShadow: shadow,
        ),
        alignment: Alignment.center,
        child: content,
      ),
    );

    return Pressable(
      onTap: enabled ? onPressed : null,
      haptic: true,
      semanticLabel: label,
      child: button,
    );
  }
}
