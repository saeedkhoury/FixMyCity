/// Interactive Liquid Glass controls: a segmented control and a switch whose
/// glass "lens" follows the finger, stretches while touched and springs into
/// place on release (Apple HIG: controls are touched, dragged and released).
///
/// Like the buttons, these are drawn with gradients and a specular rim, not a
/// blur per control (NFR-U4). Reduce Motion removes the movement; Reduce
/// Transparency (high contrast) makes the glass solid. Everything is
/// direction-aware for RTL and keeps 48dp touch targets.
library;

import 'package:flutter/material.dart';

import 'theme.dart';

const Duration _settle = Duration(milliseconds: 380);
const Duration _stretchTime = Duration(milliseconds: 260);
const double _stretch = 1.1;

Duration _motion(BuildContext context, Duration d) =>
    MediaQuery.of(context).disableAnimations ? Duration.zero : d;

bool _noMotion(BuildContext context) =>
    MediaQuery.of(context).disableAnimations;

/// Which segment lies under horizontal position [x] (0 = start edge).
int segmentAt(double x, double segmentWidth, int count) {
  if (count <= 0 || segmentWidth <= 0) return 0;
  return (x / segmentWidth).floor().clamp(0, count - 1);
}

/// A row of choices with one glass lens under the selected one. Tap a segment,
/// or press and drag the lens across; the choice is made on release.
class GlassSegmented<T> extends StatefulWidget {
  const GlassSegmented({
    super.key,
    required this.values,
    required this.labelOf,
    required this.selected,
    required this.onChanged,
  });

  final List<T> values;
  final String Function(T) labelOf;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  State<GlassSegmented<T>> createState() => _GlassSegmentedState<T>();
}

class _GlassSegmentedState<T> extends State<GlassSegmented<T>> {
  static const double _pad = 4;
  double? _fingerX; // from the start edge, inside the padding
  bool _down = false;
  double _inner = 0;

  int get _selectedIndex =>
      widget.values.indexOf(widget.selected).clamp(0, widget.values.length - 1);

  double _logicalX(Offset local, bool rtl) {
    final full = _inner + 2 * _pad;
    final x = rtl ? full - local.dx : local.dx;
    return (x - _pad).clamp(0, _inner).toDouble();
  }

  void _touch(Offset local, bool rtl) =>
      setState(() => _fingerX = _logicalX(local, rtl));

  void _release() {
    final x = _fingerX;
    final count = widget.values.length;
    setState(() {
      _fingerX = null;
      _down = false;
    });
    if (x == null) return;
    final value = widget.values[segmentAt(x, _inner / count, count)];
    if (value != widget.selected) widget.onChanged(value);
  }

  void _cancel() => setState(() {
    _fingerX = null;
    _down = false;
  });

  @override
  Widget build(BuildContext context) {
    final solid = MediaQuery.of(context).highContrast;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final count = widget.values.length;
    return LayoutBuilder(
      builder: (context, box) {
        _inner = box.maxWidth - 2 * _pad;
        final segW = _inner / count;
        final dragging = _fingerX != null && _down;
        final lensStart = dragging
            ? (_fingerX! - segW / 2).clamp(0, _inner - segW).toDouble()
            : _selectedIndex * segW;
        final under = _fingerX == null
            ? _selectedIndex
            : segmentAt(_fingerX!, segW, count);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) {
            _down = true;
            _touch(d.localPosition, rtl);
          },
          onTapUp: (_) => _release(),
          onTapCancel: _cancel,
          onHorizontalDragStart: (d) {
            _down = true;
            _touch(d.localPosition, rtl);
          },
          onHorizontalDragUpdate: (d) => _touch(d.localPosition, rtl),
          onHorizontalDragEnd: (_) => _release(),
          onHorizontalDragCancel: _cancel,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: Colors.white.withValues(alpha: solid ? 1 : 0.7),
              border: Border.all(color: Palette.outline, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(_pad),
              child: SizedBox(
                height: 48,
                child: Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: dragging
                          ? Duration.zero
                          : _motion(context, _settle),
                      curve: Curves.easeOutBack,
                      start: lensStart,
                      top: 0,
                      bottom: 0,
                      width: segW,
                      child: AnimatedScale(
                        scale: _down && !_noMotion(context) ? _stretch : 1,
                        duration: _motion(context, _stretchTime),
                        curve: Curves.easeOutBack,
                        child: const _Lens(),
                      ),
                    ),
                    Row(
                      children: [
                        for (final (i, v) in widget.values.indexed)
                          Expanded(
                            child: Semantics(
                              button: true,
                              selected: v == widget.selected,
                              label: widget.labelOf(v),
                              excludeSemantics: true,
                              onTap: () => widget.onChanged(v),
                              child: Center(
                                child: AnimatedDefaultTextStyle(
                                  duration: _motion(
                                    context,
                                    const Duration(milliseconds: 200),
                                  ),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: i == under
                                        ? Colors.white
                                        : Palette.text,
                                  ),
                                  child: Text(widget.labelOf(v)),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The tinted glass capsule that sits under the chosen segment.
class _Lens extends StatelessWidget {
  const _Lens();

  @override
  Widget build(BuildContext context) {
    final solid = MediaQuery.of(context).highContrast;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: Palette.primary,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x550A4FD0),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: solid
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.5, 1],
                  colors: [
                    Colors.white.withValues(alpha: 0.4),
                    Colors.white.withValues(alpha: 0.05),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
    );
  }
}

/// An on/off switch with a glass thumb that stretches under the finger.
/// Tap it, or drag the thumb; the state changes on release.
class GlassSwitch extends StatefulWidget {
  const GlassSwitch({super.key, required this.value, required this.onChanged});

  final bool value;

  /// Null disables the switch.
  final ValueChanged<bool>? onChanged;

  @override
  State<GlassSwitch> createState() => _GlassSwitchState();
}

class _GlassSwitchState extends State<GlassSwitch> {
  static const double _trackW = 56;
  static const double _trackH = 32;
  static const double _thumbH = 28;
  static const double _thumbW = 30;
  static const double _thumbWide = 38;
  static const double _inset = 2;

  double? _drag; // 0 (off) .. 1 (on), from the start edge
  bool _down = false;

  bool get _enabled => widget.onChanged != null;

  double get _travel => _trackW - _thumbW - 2 * _inset;

  void _end() {
    final pos = _drag;
    setState(() {
      _down = false;
      _drag = null;
    });
    if (pos != null && (pos > 0.5) != widget.value) {
      widget.onChanged?.call(pos > 0.5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final solid = MediaQuery.of(context).highContrast;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final pos = _drag ?? (widget.value ? 1.0 : 0.0);
    final wide = _down && !_noMotion(context);
    final on = pos > 0.5;
    final thumbW = wide ? _thumbWide : _thumbW;
    final track = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: on
            ? Palette.primary
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Palette.outline.withValues(alpha: 0.5),
                  Palette.outline.withValues(alpha: 0.3),
                ],
              ),
        border: Border.all(
          color: on ? Colors.white.withValues(alpha: 0.35) : Palette.outline,
        ),
      ),
      child: SizedBox(
        width: _trackW,
        height: _trackH,
        child: Stack(
          children: [
            AnimatedPositionedDirectional(
              duration: _drag != null
                  ? Duration.zero
                  : _motion(context, _settle),
              curve: Curves.easeOutBack,
              // The wide thumb grows toward the middle, never off the track.
              start: _inset + pos * _travel - (on ? thumbW - _thumbW : 0),
              top: (_trackH - 2 - _thumbH) / 2,
              child: AnimatedContainer(
                duration: _motion(context, _stretchTime),
                curve: Curves.easeOutBack,
                width: thumbW,
                height: _thumbH,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white,
                      Colors.white.withValues(alpha: solid ? 1 : 0.86),
                    ],
                  ),
                  border: Border.all(
                    color: Palette.blue.withValues(alpha: 0.18),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x330A2A66),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return Semantics(
      toggled: widget.value,
      enabled: _enabled,
      onTap: _enabled ? () => widget.onChanged!(!widget.value) : null,
      child: Opacity(
        opacity: _enabled ? 1 : 0.5,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => setState(() => _down = true) : null,
          onTapUp: _enabled
              ? (_) {
                  setState(() => _down = false);
                  widget.onChanged!(!widget.value);
                }
              : null,
          onTapCancel: () => setState(() => _down = false),
          onHorizontalDragStart: _enabled
              ? (_) => setState(() {
                  _down = true;
                  _drag = widget.value ? 1 : 0;
                })
              : null,
          onHorizontalDragUpdate: _enabled
              ? (d) => setState(() {
                  final dx = rtl ? -d.delta.dx : d.delta.dx;
                  _drag = ((_drag ?? 0) + dx / _travel).clamp(0, 1).toDouble();
                })
              : null,
          onHorizontalDragEnd: _enabled ? (_) => _end() : null,
          onHorizontalDragCancel: _end,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 64, minHeight: 48),
            child: Center(widthFactor: 1, heightFactor: 1, child: track),
          ),
        ),
      ),
    );
  }
}

/// A settings row: title and hint on the start side, a [GlassSwitch] on the
/// end. The whole row is one control for screen readers.
class GlassSwitchTile extends StatelessWidget {
  const GlassSwitchTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      container: true,
      toggled: value,
      label: title,
      hint: subtitle,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: text.bodyMedium),
                      if (subtitle != null)
                        Text(subtitle!, style: text.bodySmall),
                    ],
                  ),
                ),
              ),
              GlassSwitch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}
