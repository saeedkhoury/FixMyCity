/// Shared building blocks that give every screen the mockups' look:
/// lavender background, opaque white cards, purple pills, status chips.
library;

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import 'glass_button.dart';
import 'glass_controls.dart';
import 'theme.dart';

/// A screen with the lavender gradient behind it.
class PageShell extends StatelessWidget {
  const PageShell({
    super.key,
    required this.title,
    required this.children,
    this.actions = const [],
    this.showBack = true,
    this.bottom,
    this.leading,
    this.centerTitle,
    this.header,
  });

  final String title;
  final List<Widget> children;
  final List<Widget> actions;
  final bool showBack;
  final Widget? bottom;
  final Widget? leading;

  /// Stays above the scrolling content, for a map that has its own gestures.
  final Widget? header;

  /// Defaults to centred titles on pushed screens, start-aligned on tabs.
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        automaticallyImplyLeading: showBack,
        leading: leading,
        title: Text(title),
        centerTitle: centerTitle ?? showBack,
        actions: [...actions, const SizedBox(width: 8)],
        flexibleSpace: const _GlassFill(),
      ),
      body: AppBackdrop(
        child: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ?header,
              Expanded(
                child: ListView(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 32),
                  children: [
                    for (final (i, c) in children.indexed)
                      EntranceFade(index: i, child: c),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottom,
    );
  }
}

/// Glass is used only for the header and the bottom bar (NFR-U4).
class _GlassFill extends StatelessWidget {
  const _GlassFill();

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).highContrast;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: reduce ? 0 : 14, sigmaY: 14),
        child: Container(
          color: Colors.white.withValues(alpha: reduce ? 1 : 0.62),
        ),
      ),
    );
  }
}

/// A frosted-glass card: translucent white, a bright rim, a soft blue shadow.
class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsetsDirectional.all(16),
    this.color = Colors.white,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color color;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.color;
    final radius = BorderRadius.circular(22);
    final opaque = MediaQuery.of(context).highContrast;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      // A tappable card dips slightly under the finger and springs back.
      child: GlassPress(
        pressed: _pressed && widget.onTap != null,
        scale: 0.98,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: const [
              BoxShadow(
                color: Palette.shadow,
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Material(
              color: color.withValues(alpha: opaque ? 1 : 0.82),
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: BorderSide(
                  color: Colors.white.withValues(alpha: opaque ? 0 : 0.95),
                  width: 1.2,
                ),
              ),
              child: InkWell(
                borderRadius: radius,
                onTap: widget.onTap,
                onHighlightChanged: (v) => setState(() => _pressed = v),
                child: Padding(padding: widget.padding, child: widget.child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The screen background: pale blue with two soft glows, so the glass cards
/// and the bar have something to refract. Static, so it costs nothing to
/// repaint.
class AppBackdrop extends StatelessWidget {
  const AppBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: Palette.background),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(
            top: -120,
            left: -90,
            child: _Glow(size: 320, color: Color(0x553D8BFF)),
          ),
          const Positioned(
            bottom: 60,
            right: -140,
            child: _Glow(size: 360, color: Color(0x44A8C8FF)),
          ),
          child,
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withAlpha(0)]),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return Semantics(
      button: true,
      enabled: enabled,
      child: AnimatedScale(
        scale: _pressed && enabled && !reduceMotion ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: enabled ? Palette.primary : null,
            color: enabled ? null : const Color(0xFFB3C3E0),
            borderRadius: BorderRadius.circular(28),
            boxShadow: enabled
                ? const [
                    BoxShadow(
                      color: Color(0x660A4FD0),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: widget.onPressed,
              onHighlightChanged: (v) => setState(() => _pressed = v),
              child: GlassSheen(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 52),
                  child: Padding(
                    // Keeps long labels off the rounded ends of the capsule.
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 22,
                      vertical: 8,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(widget.icon, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                          ],
                          Flexible(
                            child: Text(
                              widget.label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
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
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon == null ? null : Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: Palette.blue,
        backgroundColor: Colors.white.withValues(alpha: 0.85),
        side: BorderSide(
          color: Palette.blue.withValues(alpha: 0.35),
          width: 1.2,
        ),
        shape: const StadiumBorder(),
        minimumSize: Size(compact ? 48 : 64, compact ? 44 : 52),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        padding: EdgeInsetsDirectional.symmetric(horizontal: compact ? 14 : 20),
      ),
    );
  }
}

/// Pale lavender message area with an information icon.
class InfoBox extends StatelessWidget {
  const InfoBox({
    super.key,
    required this.text,
    this.icon = Icons.info_outline,
    this.isError = false,
  });

  final String text;
  final IconData icon;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final color = isError ? Palette.error : Palette.blue;
    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: 12),
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: isError ? const Color(0xFFFCEEEE) : Palette.tint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: isError ? Palette.error : Palette.textSecondary,
                fontSize: 13.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The simulated-municipality notice (FR-71).
class SimulationNotice extends StatelessWidget {
  const SimulationNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.shield_outlined, color: Palette.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.t('notice.title'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  s.t('notice.body'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 15,
        color: Palette.text,
      ),
    ),
  );
}

class FieldError extends StatelessWidget {
  const FieldError(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(top: 6, bottom: 4),
    child: Row(
      children: [
        const Icon(Icons.error_outline, size: 16, color: Palette.error),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Palette.error, fontSize: 13),
          ),
        ),
      ],
    ),
  );
}

/// Three-way language switch (FR-07): a glass lens you can tap or drag.
class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return GlassSegmented<AppLanguage>(
      values: AppLanguage.values,
      labelOf: (l) => l.nativeName,
      selected: state.language,
      onChanged: state.setLanguage,
    );
  }
}

IconData categoryIcon(ReportCategory c) => switch (c) {
  ReportCategory.roadAndPotholes => Icons.add_road,
  ReportCategory.streetlights => Icons.lightbulb_outline,
  ReportCategory.sidewalks => Icons.directions_walk,
  ReportCategory.wasteAndDumping => Icons.delete_outline,
  ReportCategory.damagedProperty => Icons.chair_outlined,
  ReportCategory.other => Icons.help_outline,
};

/// Status shown by text, icon and tint, never by colour alone.
class StatusChip extends StatelessWidget {
  const StatusChip(this.status, {super.key});
  final ReportStatus status;

  static (IconData, Color, Color) _style(ReportStatus s) => switch (s) {
    ReportStatus.submitted => (
      Icons.send_outlined,
      const Color(0xFFE3EEFF),
      const Color(0xFF0A4FD0),
    ),
    ReportStatus.inReview => (
      Icons.visibility_outlined,
      const Color(0xFFFFF1D6),
      const Color(0xFF7A4B00),
    ),
    ReportStatus.inProgress => (
      Icons.build_outlined,
      const Color(0xFFDDEBFF),
      const Color(0xFF0B4A9E),
    ),
    ReportStatus.resolved => (
      Icons.check_circle_outline,
      const Color(0xFFDDF5E5),
      const Color(0xFF1B6B3A),
    ),
    ReportStatus.rejected => (
      Icons.cancel_outlined,
      const Color(0xFFFCE3E3),
      const Color(0xFF9E1C1C),
    ),
    ReportStatus.duplicate => (
      Icons.content_copy,
      const Color(0xFFEAE6FF),
      const Color(0xFF4A3BC4),
    ),
    ReportStatus.withdrawn => (
      Icons.undo,
      const Color(0xFFECECF2),
      const Color(0xFF45435A),
    ),
  };

  @override
  Widget build(BuildContext context) {
    final (icon, bg, fg) = _style(status);
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              AppScope.of(context).strings.status(status),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A report photo: an uploaded image, or a drawn sample scene. Photos are
/// never mirrored in right-to-left layouts (FR-62).
class PhotoTile extends StatelessWidget {
  const PhotoTile({super.key, required this.photo, this.size = 96});
  final ReportPhoto photo;
  final double size;

  @override
  Widget build(BuildContext context) {
    final url = photo.url;
    if (url != null) {
      final full = AppScope.of(context).gateway.photoUrl(url);
      return ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          full,
          width: size,
          height: size,
          fit: BoxFit.cover,
          semanticLabel: 'Report photo',
          errorBuilder: (_, _, _) => SizedBox.square(
            dimension: size,
            child: const ColoredBox(
              color: Palette.tint,
              child: Icon(Icons.broken_image_outlined, color: Palette.outline),
            ),
          ),
        ),
      );
    }
    final unclear = photo.aiCategory == null;
    final colors = unclear
        ? const [Color(0xFFB4C0D6), Color(0xFF8997B2)]
        : const [Color(0xFF9DB2D6), Color(0xFF5B7098)];
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: size * 0.38,
                child: Container(color: const Color(0x33000000)),
              ),
              Center(
                child: Icon(
                  unclear ? Icons.blur_on : categoryIcon(photo.scene),
                  size: size * 0.44,
                  color: Colors.white.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.text, this.action});
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsetsDirectional.all(24),
      child: Column(
        children: [
          const Icon(Icons.inbox_outlined, size: 40, color: Palette.outline),
          const SizedBox(height: 10),
          Text(text, textAlign: TextAlign.center),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

/// FR-63: text typed by users keeps its own reading direction, also inside
/// a line in the other direction. Wraps it in a first-strong isolate.
String userText(String text) => '\u2068$text\u2069';

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// The FixMyCity logo as a rounded app-icon tile. Decorative: the app name
/// is always written next to it, so screen readers skip the image.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.225),
        boxShadow: const [
          BoxShadow(
            color: Palette.shadow,
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.225),
        child: Image.asset(
          'assets/images/fixmycity-logo.jpg',
          fit: BoxFit.cover,
          excludeFromSemantics: true,
        ),
      ),
    );
  }
}

/// Fades and lifts a block in once, later blocks a little after earlier ones.
/// With Reduce Motion the content is simply there.
class EntranceFade extends StatelessWidget {
  const EntranceFade({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  static const Duration _step = Duration(milliseconds: 40);
  static const Duration _base = Duration(milliseconds: 280);
  static const int _maxStaggered = 6;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final delay = _step * (index < _maxStaggered ? index : _maxStaggered);
    final total = _base + delay;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
