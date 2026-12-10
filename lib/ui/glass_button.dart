/// Apple-style Liquid Glass buttons: capsule shapes, a bright specular rim
/// along the top edge, a soft glow instead of a Material ripple, and a
/// springy press (the button dips under the finger and bounces back).
///
/// Glass is drawn with gradients, not a blur per button (NFR-U4: real blur
/// stays on the header and bottom bar). Reduce Motion removes the movement;
/// Reduce Transparency (high contrast) turns glass fills solid.
library;

import 'package:flutter/material.dart';

import 'theme.dart';

const double _pressedScale = 0.95;
const Duration _pressIn = Duration(milliseconds: 90);
const Duration _pressOut = Duration(milliseconds: 380);

/// Scales [child] down while [pressed] and springs it back on release.
class GlassPress extends StatelessWidget {
  const GlassPress({
    super.key,
    required this.pressed,
    required this.child,
    this.scale = _pressedScale,
  });

  final bool pressed;

  /// Size while pressed: 0.95 for buttons, closer to 1 for large surfaces.
  final double scale;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return AnimatedScale(
      scale: pressed && !still ? scale : 1,
      duration: still ? Duration.zero : (pressed ? _pressIn : _pressOut),
      curve: pressed ? Curves.easeOut : Curves.easeOutBack,
      child: child,
    );
  }
}

/// The bright upper rim and sheen of a glass capsule, drawn over the fill.
class GlassSheen extends StatelessWidget {
  const GlassSheen({super.key, this.strength = 1, required this.child});

  /// 1 on a dark tinted button, about 0.5 on a light glass one.
  final double strength;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final solid = MediaQuery.of(context).highContrast;
    return Stack(
      alignment: Alignment.center,
      children: [
        if (!solid)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.55 * strength),
                    width: 1,
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0, 0.5, 1],
                    colors: [
                      Colors.white.withValues(alpha: 0.42 * strength),
                      Colors.white.withValues(alpha: 0.06 * strength),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        child,
      ],
    );
  }
}

Widget _plainForeground(
  BuildContext context,
  Set<WidgetState> states,
  Widget? child,
) => GlassPress(pressed: states.contains(WidgetState.pressed), child: child!);

const _capsule = StadiumBorder();

/// Soft glow on press in place of the Material ripple.
final WidgetStateProperty<Color?> _glow = WidgetStateProperty.resolveWith(
  (states) => states.contains(WidgetState.pressed)
      ? Palette.blue.withValues(alpha: 0.12)
      : states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused)
      ? Palette.blue.withValues(alpha: 0.07)
      : null,
);

/// Button themes that turn every Material button in the app into a glass one.
FilledButtonThemeData glassFilledTheme() => FilledButtonThemeData(
  style:
      FilledButton.styleFrom(
        shape: _capsule,
        minimumSize: const Size(64, 48),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        splashFactory: NoSplash.splashFactory,
        elevation: 0,
        shadowColor: const Color(0x660A4FD0),
      ).copyWith(
        foregroundBuilder: _plainForeground,
        overlayColor: WidgetStatePropertyAll(
          Colors.white.withValues(alpha: 0.14),
        ),
      ),
);

OutlinedButtonThemeData glassOutlinedTheme() => OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    shape: _capsule,
    minimumSize: const Size(64, 48),
    foregroundColor: Palette.blue,
    backgroundColor: Colors.white.withValues(alpha: 0.72),
    side: BorderSide(color: Palette.blue.withValues(alpha: 0.28)),
    textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
    splashFactory: NoSplash.splashFactory,
  ).copyWith(foregroundBuilder: _plainForeground, overlayColor: _glow),
);

TextButtonThemeData glassTextTheme() => TextButtonThemeData(
  style: TextButton.styleFrom(
    shape: _capsule,
    minimumSize: const Size(48, 48),
    foregroundColor: Palette.blue,
    textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
    splashFactory: NoSplash.splashFactory,
  ).copyWith(foregroundBuilder: _plainForeground, overlayColor: _glow),
);

IconButtonThemeData glassIconTheme() => IconButtonThemeData(
  style: IconButton.styleFrom(
    minimumSize: const Size(48, 48),
    splashFactory: NoSplash.splashFactory,
  ).copyWith(foregroundBuilder: _plainForeground, overlayColor: _glow),
);

/// A selectable glass capsule, used for the filter pills (All / Active /
/// Resolved) and every other choice chip. Selected: tinted blue glass with a
/// white label. Not selected: clear frosted glass with a dark label.
class GlassPill extends StatefulWidget {
  const GlassPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  State<GlassPill> createState() => _GlassPillState();
}

class _GlassPillState extends State<GlassPill> {
  bool _pressed = false;

  void _set(bool v) {
    if (_pressed != v) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final still = media.disableAnimations;
    final solid = media.highContrast;
    final selected = widget.selected;
    final fill = selected
        ? Palette.primary
        : LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: solid ? 1 : 0.9),
              Colors.white.withValues(alpha: solid ? 1 : 0.55),
            ],
          );
    return Semantics(
      button: true,
      selected: selected,
      label: widget.label,
      excludeSemantics: true,
      onTap: widget.onSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onSelected,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Align(
            widthFactor: 1,
            heightFactor: 1,
            child: GlassPress(
              pressed: _pressed,
              child: AnimatedContainer(
                duration: still
                    ? Duration.zero
                    : const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  gradient: fill,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.35)
                        : Palette.blue.withValues(alpha: 0.22),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (selected ? const Color(0x550A4FD0) : Colors.black)
                          .withValues(alpha: selected ? 0.33 : 0.06),
                      blurRadius: selected ? 14 : 8,
                      offset: Offset(0, selected ? 6 : 3),
                    ),
                  ],
                ),
                child: GlassSheen(
                  strength: selected ? 1 : 0.5,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 18,
                      vertical: 9,
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: still
                          ? Duration.zero
                          : const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: selected ? Colors.white : Palette.text,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                      child: Text(widget.label),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
