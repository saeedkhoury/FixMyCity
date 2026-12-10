/// Colours and theme from the mockups' visual language
/// (docs/design/mockups/README.md on branch docs/mockups).
library;

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;

import 'package:flutter/material.dart';

import 'glass_button.dart';

abstract final class Palette {
  // Blue-and-white Liquid Glass (reference: MVP UI references, 2026-12).
  static const Color bgTop = Color(0xFFF5F9FF);
  static const Color bgBottom = Color(0xFFDCEAFF);
  static const Color blueLight = Color(0xFF1A6BEB); // 4.8:1 with white text
  static const Color blueDark = Color(0xFF0A55DC);
  static const Color blue = Color(0xFF0A63F0);
  static const Color tint = Color(0xFFEAF2FF);
  static const Color outline = Color(0xFF7C90B3);
  static const Color text = Color(0xFF0B1F44);
  static const Color textSecondary = Color(0xFF475A7D);
  static const Color shadow = Color(0x290A4FD0);
  static const Color error = Color(0xFFD92D20);

  /// Deep navy of the CRM sidebar.
  static const Color navy = Color(0xFF0B2A6B);
  static const Color navyDeep = Color(0xFF06173F);

  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgTop, bgBottom],
  );

  static const LinearGradient primary = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [blueLight, blueDark],
  );

  static const LinearGradient sidebar = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [navy, navyDeep],
  );
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: Palette.blue,
    primary: Palette.blue,
    surface: Colors.white,
    onSurface: Palette.text,
    error: Palette.error,
  );
  final outline = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(color: Palette.outline, width: 1.5),
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: Palette.bgTop,
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        color: Palette.text,
        fontSize: 24,
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w700,
        color: Palette.text,
        fontSize: 17,
      ),
      bodyMedium: TextStyle(color: Palette.text, fontSize: 15, height: 1.35),
      bodySmall: TextStyle(
        color: Palette.textSecondary,
        fontSize: 13,
        height: 1.35,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: Palette.text,
      titleTextStyle: TextStyle(
        color: Palette.text,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: outline,
      enabledBorder: outline,
      focusedBorder: outline.copyWith(
        borderSide: const BorderSide(color: Palette.blue, width: 2),
      ),
      errorBorder: outline.copyWith(
        borderSide: const BorderSide(color: Palette.error, width: 1.5),
      ),
      contentPadding: const EdgeInsetsDirectional.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      hintStyle: const TextStyle(color: Palette.textSecondary),
    ),
    filledButtonTheme: glassFilledTheme(),
    outlinedButtonTheme: glassOutlinedTheme(),
    textButtonTheme: glassTextTheme(),
    iconButtonTheme: glassIconTheme(),
    splashFactory: NoSplash.splashFactory,
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white.withValues(alpha: 0.94),
      surfaceTintColor: Colors.transparent,
      elevation: 24,
      shadowColor: Palette.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.9)),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: Colors.white.withValues(alpha: 0.94),
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: Colors.white.withValues(alpha: 0.95),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.9)),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
      },
    ),
    materialTapTargetSize: MaterialTapTargetSize.padded,
  );
}
