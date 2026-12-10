/// A floating "Liquid Glass" bottom bar (Apple HIG: glass is for the
/// navigation layer that floats above the content, never for the content).
///
/// Flutter has no native Liquid Glass, so it is approximated with a blur that
/// also boosts colour saturation, a translucent gradient fill, a thin
/// specular edge, a soft shadow, and a glass "lens" that glides under the
/// selected item. Reduce Motion removes the glide; high contrast (the closest
/// Flutter signal to Reduce Transparency) switches to an opaque bar.
library;

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'theme.dart';

const double _barHeight = 68;
const double _barRadius = 34;
const double _blurSigma = 26;
const Duration _glide = Duration(milliseconds: 380);

// Boosts saturation so the content behind the glass looks vivid, as the real
// material does, instead of washed out.
const List<double> _saturate = [
  1.5, -0.4, -0.1, 0, 0, //
  -0.2, 1.3, -0.1, 0, 0, //
  -0.2, -0.4, 1.6, 0, 0, //
  0, 0, 0, 1, 0,
];

class GlassNavBar extends StatefulWidget {
  const GlassNavBar({
    super.key,
    required this.slots,
    required this.selectedSlot,
    this.onSlotSelected,
    this.inertSlots = const {},
  });

  /// Equal-width items, left to right (mirrored automatically in RTL). A slot
  /// can be any widget, for example the centre "New" button.
  final List<Widget> slots;

  /// The slot that holds the lens, or null when none is selected.
  final int? selectedSlot;

  /// Called when the lens is dragged onto another slot and released. Taps are
  /// handled by the slots themselves.
  final ValueChanged<int>? onSlotSelected;

  /// Slots the lens cannot land on (for example the centre "New" button).
  final Set<int> inertSlots;

  @override
  State<GlassNavBar> createState() => _GlassNavBarState();
}

class _GlassNavBarState extends State<GlassNavBar> {
  double? _fingerSlot; // fractional slot under the finger while dragging
  bool _touching = false;
  double _width = 0;

  List<Widget> get slots => widget.slots;

  void _drag(Offset local, bool rtl) {
    final count = slots.length;
    if (_width <= 0 || count < 2) return;
    final x = rtl ? _width - local.dx : local.dx;
    setState(
      () => _fingerSlot = (x / _width * count - 0.5)
          .clamp(0, count - 1)
          .toDouble(),
    );
  }

  void _drop() {
    final slot = _fingerSlot?.round();
    setState(() => _fingerSlot = null);
    if (slot == null ||
        slot == widget.selectedSlot ||
        widget.inertSlots.contains(slot)) {
      return;
    }
    widget.onSlotSelected?.call(slot);
  }

  @override
  Widget build(BuildContext context) {
    final selectedSlot = widget.selectedSlot;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final media = MediaQuery.of(context);
    final opaque = media.highContrast;
    final glide = media.disableAnimations ? Duration.zero : _glide;
    final selected = selectedSlot;
    final count = slots.length;
    final dragging = _fingerSlot != null;
    final position = _fingerSlot ?? selected?.toDouble();
    final lensX = position == null || count < 2
        ? 0.0
        : -1 + 2 * position / (count - 1);

    final bar = ClipRRect(
      borderRadius: BorderRadius.circular(_barRadius),
      child: BackdropFilter(
        filter: opaque
            ? ImageFilter.blur()
            : ImageFilter.compose(
                outer: const ColorFilter.matrix(_saturate),
                inner: ImageFilter.blur(sigmaX: _blurSigma, sigmaY: _blurSigma),
              ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_barRadius),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: opaque
                  ? const [Colors.white, Colors.white]
                  : [
                      Colors.white.withValues(alpha: 0.70),
                      Colors.white.withValues(alpha: 0.42),
                    ],
            ),
            // The specular edge: light catches the rim of the glass.
            border: Border.all(
              color: Colors.white.withValues(alpha: opaque ? 0 : 0.85),
              width: 1.2,
            ),
          ),
          child: SizedBox(
            height: _barHeight,
            child: LayoutBuilder(
              builder: (context, box) {
                _width = box.maxWidth;
                return Listener(
                  onPointerDown: (_) => setState(() => _touching = true),
                  onPointerUp: (_) => setState(() => _touching = false),
                  onPointerCancel: (_) => setState(() => _touching = false),
                  child: GestureDetector(
                    onHorizontalDragStart: (d) => _drag(d.localPosition, rtl),
                    onHorizontalDragUpdate: (d) => _drag(d.localPosition, rtl),
                    onHorizontalDragEnd: (_) => _drop(),
                    onHorizontalDragCancel: () =>
                        setState(() => _fingerSlot = null),
                    child: Stack(
                      children: [
                        if (position != null && count > 0)
                          AnimatedAlign(
                            duration: dragging ? Duration.zero : glide,
                            curve: Curves.easeOutBack,
                            alignment: AlignmentDirectional(lensX, 0),
                            child: FractionallySizedBox(
                              widthFactor: 1 / count,
                              heightFactor: 1,
                              // Touched glass swells, like the real material.
                              child: AnimatedScale(
                                scale: _touching && !media.disableAnimations
                                    ? 1.12
                                    : 1,
                                duration: media.disableAnimations
                                    ? Duration.zero
                                    : const Duration(milliseconds: 260),
                                curve: Curves.easeOutBack,
                                child: const _Lens(),
                              ),
                            ),
                          ),
                        Row(
                          children: [
                            for (final slot in slots) Expanded(child: slot),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
      child: SafeArea(
        top: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_barRadius),
            boxShadow: const [
              BoxShadow(
                color: Palette.shadow,
                blurRadius: 30,
                offset: Offset(0, 12),
              ),
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: bar,
        ),
      ),
    );
  }
}

/// The glass pill under the selected item: a lighter, tinted lens.
class _Lens extends StatelessWidget {
  const _Lens();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_barRadius - 6),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Palette.blue.withValues(alpha: 0.22),
              Palette.blue.withValues(alpha: 0.10),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Palette.blue.withValues(alpha: 0.18),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.9),
            width: 1,
          ),
        ),
      ),
    );
  }
}
