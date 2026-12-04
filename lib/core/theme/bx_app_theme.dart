// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/core/theme/bx_app_theme.dart
// Architecture: Core Layer - Bx App Theme
// Purpose: Build the Tayara Una themes from the brand palette

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';

import 'package:tayara/core/constant/bx_app_constant.dart';

import 'bx_app_colors.dart';

/// Builds the light and dark [UnaThemeData] used by the application.
///
/// The palette in [BxAppColors] is mapped onto a [UnaColorScheme], so every
/// Una component (buttons, cards, inputs, sheets, navigation) picks the brand
/// colours up from the theme instead of from per-screen constants.
///
/// Breakpoints keep the app's existing widths: phones below 600, tablets from
/// 600 to 1199 (breakpoints `sm`/`md`), desktop from 1200 (`lg`). Una also
/// switches its mobile/desktop metrics at `md`, so the touch metrics end at
/// the phone width.
///
/// This class cannot be instantiated.
class BxAppTheme {
  BxAppTheme._();

  /// The breakpoints the whole app is laid out against.
  static Breakpoints get breakpoints =>
      Breakpoints(sm: 600, md: 601, lg: 1200, xl: 1600, xxl: 1920);

  /// Light theme: white cards on the cool off-white canvas.
  static UnaThemeData get lightTheme => _build(Brightness.light);

  /// Dark theme: the same hierarchy on the dark surfaces.
  static UnaThemeData get darkTheme => _build(Brightness.dark);

  static UnaThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = UnaColorScheme(
      background: isDark ? BxAppColors.darkBackground : BxAppColors.background,
      foreground: isDark
          ? BxAppColors.darkOnBackground
          : BxAppColors.onBackground,
      card: isDark ? BxAppColors.darkSurface : BxAppColors.surface,
      cardForeground: isDark
          ? BxAppColors.darkOnSurface
          : BxAppColors.onSurface,
      popover: isDark ? BxAppColors.darkSurface : BxAppColors.surface,
      popoverForeground: isDark
          ? BxAppColors.darkOnSurface
          : BxAppColors.onSurface,
      primary: BxAppColors.primary,
      primaryForeground: BxAppColors.onPrimary,
      secondary: isDark ? const Color(0xFF374151) : const Color(0xFFF3F4F6),
      secondaryForeground: isDark
          ? BxAppColors.darkOnBackground
          : BxAppColors.onBackground,
      muted: isDark ? const Color(0xFF262626) : const Color(0xFFF3F4F6),
      mutedForeground: isDark ? BxAppColors.darkMuted : const Color(0xFF6B7280),
      accent: isDark ? const Color(0xFF1F2937) : const Color(0xFFEEF2FF),
      accentForeground: isDark
          ? const Color(0xFF93C5FD)
          : BxAppColors.primaryDark,
      destructive: BxAppColors.error,
      destructiveForeground: BxAppColors.onError,
      border: isDark ? BxAppColors.darkBorder : BxAppColors.border,
      input: isDark ? BxAppColors.darkBorder : BxAppColors.border,
      ring: BxAppColors.primary,
      selection: isDark ? const Color(0xFF1E3A8A) : const Color(0xFFDBEAFE),
      success: BxAppColors.success,
      warning: isDark ? BxAppColors.amber : BxAppColors.warning,
      tint: isDark ? const Color(0xFF1E3A8A) : const Color(0xFFDBEAFE),
      tintForeground: isDark
          ? const Color(0xFFBFDBFE)
          : BxAppColors.primaryDark,
    );

    return UnaThemeData(
      brightness: brightness,
      colorScheme: scheme,
      breakpoints: breakpoints,
      radius: BorderRadius.circular(12),
      textTheme: UnaTextTheme(family: BxAppFonts.bxAppFonts),
      cardTheme: UnaCardTheme(
        backgroundColor: isDark ? BxAppColors.darkSurface : BxAppColors.surface,
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}
