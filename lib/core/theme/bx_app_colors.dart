// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/core/themes/bx_app_colors.dart
// Architecture: Core Layer - Bx App Colors
// Purpose: Define the colors for the application

import 'package:material_ui/material_ui.dart';

/// Defines the application's colour palette, including brand primary and
/// secondary colours, semantic status colours, and neutral colours for
/// both light and dark themes.
///
/// All colours are [Color] constants. This class cannot be instantiated.
class BxAppColors {
  BxAppColors._();

  // Main color (0xFF2563EB -> #2563EB)
  /// The primary brand colour used for app bars, buttons, and key accents.
  static const Color primary = Color(0xFF2563EB);

  // Light variant for gradients / surfaces
  /// Lighter variant of the primary colour, suitable for gradients or
  /// elevated surfaces.
  static const Color primaryLight = Color(0xFF6B9BFF);

  // Dark variant for pressed states / contrast
  /// Darker variant of the primary colour, used for pressed states or
  /// high-contrast elements.
  static const Color primaryDark = Color(0xFF1E4FBB);

  // Secondary color (complementary to primary – can be adjusted)
  /// Complementary secondary colour, used for floating action buttons,
  /// selection controls, and other secondary UI elements.
  static const Color secondary = Color(0xFFC49A6C);

  /// Lighter variant of the secondary colour, for hover or subtle
  /// secondary backgrounds.
  static const Color secondaryLight = Color(0xFFE0BC97);

  /// Darker variant of the secondary colour, for active/pressed
  /// secondary states.
  static const Color secondaryDark = Color(0xFF9E7648);

  // Semantic colors
  /// Colour indicating a successful action or positive status.
  static const Color success = Color(0xFF16A24A);

  /// Colour indicating a warning or cautionary state.
  static const Color warning = Color(0xFFD97705);

  /// Colour indicating an error or destructive action.
  static const Color error = Color(0xFFEF4444);

  /// Colour used for informational messages or highlights.
  static const Color info = Color(0xFF0288D1);

  // Extended semantic / accent colors (Figma-matched)
  /// Teal accent used for premium features and secondary success states.
  static const Color teal = Color(0xFF10B981);

  /// Purple accent for VIP / premium trip badges.
  static const Color purple = Color(0xFF9333EA);

  /// Pink accent for wishlist and favourite actions.
  static const Color pink = Color(0xFFDA2677);

  /// Brown / amber accent for secondary CTAs and highlights.
  static const Color brown = Color(0xFFB45309);

  /// Amber colour for star ratings and highlights.
  static const Color amber = Color(0xFFF59E0B);

  // Neutral palette
  /// Colour for borders and dividers.
  static const Color border = Color(0xFFE5E7EB);

  /// Colour for secondary / muted text.
  static const Color muted = Color(0xFF666666);

  /// Colour for placeholder text and very muted UI elements.
  static const Color mutedLight = Color(0xFF9CA3AF);

  // Neutral colors (light theme)
  /// Default scaffold background colour for the light theme.
  static const Color background = Color(0xFFF5F7FA);

  /// Surface colour for cards, dialogs, and sheets in the light theme.
  static const Color surface = Color(0xFFFFFFFF);

  /// Colour of text and icons displayed on [primary] backgrounds.
  static const Color onPrimary = Color(0xFFFFFFFF);

  /// Colour of text and icons displayed on [secondary] backgrounds.
  static const Color onSecondary = Color(0xFFFFFFFF);

  /// Colour of text and icons displayed on [teal] backgrounds.
  static const Color onTeal = Color(0xFFFFFFFF);

  /// Colour of text and icons displayed on [purple] backgrounds.
  static const Color onPurple = Color(0xFFFFFFFF);

  /// Colour of text and icons displayed on [pink] backgrounds.
  static const Color onPink = Color(0xFFFFFFFF);

  /// Default text colour on the light theme's background.
  static const Color onBackground = Color(0xFF111827);

  /// Default text colour on the light theme's surfaces.
  static const Color onSurface = Color(0xFF111827);

  /// Colour of text and icons displayed on [error] backgrounds.
  static const Color onError = Color(0xFFFFFFFF);

  // Dark theme variants
  /// Scaffold background colour for the dark theme.
  static const Color darkBackground = Color(0xFF121212);

  /// Surface colour for cards, dialogs, and sheets in the dark theme.
  static const Color darkSurface = Color(0xFF1E1E1E);

  /// Border colour for cards and inputs in the dark theme.
  static const Color darkBorder = Color(0xFF374151);

  /// Muted text colour in the dark theme.
  static const Color darkMuted = Color(0xFF9CA3AF);

  /// Default text colour on the dark theme's background.
  static const Color darkOnBackground = Color(0xFFE0E0E0);

  /// Default text colour on the dark theme's surfaces.
  static const Color darkOnSurface = Color(0xFFE0E0E0);
}
