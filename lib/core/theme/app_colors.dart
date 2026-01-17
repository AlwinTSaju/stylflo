/// App Color Palette
/// Minimalist, premium color scheme with dark mode support
library;
import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Soft, modern palette
  static const Color primary = Color(0xFF6C5CE7); // Purple accent
  static const Color primaryDark = Color(0xFF5F3DC4);
  static const Color primaryLight = Color(0xFFEBE5FF);

  // Secondary Colors
  static const Color secondary = Color(0xFF00B894); // Soft green
  static const Color secondaryDark = Color(0xFF009970);
  static const Color secondaryLight = Color(0xFFE8F8F5);

  // Tertiary Colors
  static const Color tertiary = Color(0xFFFFB627); // Warm gold
  static const Color tertiaryLight = Color(0xFFFFF4E0);

  // Neutral Colors - Light Theme
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color mediumGrey = Color(0xFFEEEEEE);
  static const Color darkGrey = Color(0xFFBDBDBD);
  static const Color charcoal = Color(0xFF424242);
  static const Color black = Color(0xFF1A1A1A);

  // Neutral Colors - Dark Theme
  static const Color darkBg = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkText = Color(0xFFE0E0E0);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color lightBackground = Color(0xFFFAFAFA);

  // Status Colors
  static const Color success = Color(0xFF27AE60);
  static const Color error = Color(0xFFE74C3C);
  static const Color warning = Color(0xFFF39C12);
  static const Color info = Color(0xFF3498DB);

  // Gradient Colors
  static const List<Color> gradientPrimary = [
    Color(0xFF6C5CE7),
    Color(0xFF5F3DC4),
  ];

  static const List<Color> gradientSuccess = [
    Color(0xFF00B894),
    Color(0xFF009970),
  ];

  // Transparent variants
  static Color primaryTransparent = const Color(0xFF6C5CE7).withOpacity(0.1);
  static Color primaryTransparent20 = const Color(0xFF6C5CE7).withOpacity(0.2);
  static Color primaryTransparent30 = const Color(0xFF6C5CE7).withOpacity(0.3);

  // Light Theme
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: white,
    primaryContainer: primaryLight,
    onPrimaryContainer: primary,
    secondary: secondary,
    onSecondary: white,
    secondaryContainer: secondaryLight,
    onSecondaryContainer: secondary,
    tertiary: tertiary,
    onTertiary: black,
    tertiaryContainer: tertiaryLight,
    onTertiaryContainer: tertiary,
    error: error,
    onError: white,
    surface: lightGrey,
    onSurface: charcoal,
    outline: darkGrey,
    outlineVariant: mediumGrey,
  );

  // Dark Theme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: darkBg,
    primaryContainer: primaryDark,
    onPrimaryContainer: primaryLight,
    secondary: secondary,
    onSecondary: darkBg,
    secondaryContainer: secondaryDark,
    onSecondaryContainer: secondaryLight,
    tertiary: tertiary,
    onTertiary: black,
    tertiaryContainer: Color(0xFFE6A500),
    onTertiaryContainer: tertiaryLight,
    error: error,
    onError: darkBg,
    surface: darkCard,
    onSurface: darkText,
    outline: Color(0xFF4A4A4A),
    outlineVariant: Color(0xFF333333),
  );
}
