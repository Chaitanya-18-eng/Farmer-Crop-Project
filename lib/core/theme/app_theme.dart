import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens from Stitch MCP:
/// • Primary color: #49ec13 (vibrant green)
/// • Font: Inter
/// • Corner radius: 8px
/// • Mode: Light
class AppTheme {
  AppTheme._();

  // ── Brand Colors (from Stitch MCP customColor: #49ec13) ──────────────────
  static const Color primaryGreen = Color(0xFF49EC13);
  static const Color primaryDark = Color(0xFF2B8A0A);
  static const Color primaryLight = Color(0xFFB8F89A);
  static const Color onPrimary = Color(0xFF0D2E04);

  // Neutrals
  static const Color surface = Color(0xFFF8FFF5);
  static const Color surfaceVariant = Color(0xFFEDF7E8);
  static const Color onSurface = Color(0xFF1A2E14);
  static const Color onSurfaceVariant = Color(0xFF4A6040);
  static const Color outline = Color(0xFFB2CCB0);
  static const Color background = Color(0xFFF4FCF0);

  // Semantic
  static const Color errorColor = Color(0xFFBA1A1A);
  static const Color warningColor = Color(0xFFE6A817);
  static const Color successColor = Color(0xFF1DB954);

  // Severity Colors
  static const Color severityLow = Color(0xFF43A047);
  static const Color severityModerate = Color(0xFFFFA000);
  static const Color severityHigh = Color(0xFFE53935);
  static const Color severityCritical = Color(0xFF880E4F);

  static const double _radius = 8.0;

  // ── Light Theme ──────────────────────────────────────────────────────────
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryGreen,
      brightness: Brightness.light,
    ).copyWith(
      primary: primaryGreen,
      onPrimary: onPrimary,
      primaryContainer: primaryLight,
      onPrimaryContainer: primaryDark,
      surface: surface,
      onSurface: onSurface,
      surfaceContainerHighest: surfaceVariant,
      error: errorColor,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).copyWith(
      displayLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: onSurface,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineLarge: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: onSurface,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: onSurface,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: onSurface,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: surface,
      foregroundColor: onSurface,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      indicatorColor: primaryLight,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryDark,
          );
        }
        return GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: primaryDark);
        }
        return const IconThemeData(color: onSurfaceVariant);
      }),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: onPrimary,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryDark,
        side: const BorderSide(color: primaryGreen, width: 1.5),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radius),
        side: const BorderSide(color: outline, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radius),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radius),
        borderSide: const BorderSide(color: outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radius),
        borderSide: const BorderSide(color: primaryGreen, width: 2),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: outline,
      thickness: 1,
    ),
    scaffoldBackgroundColor: background,
    splashColor: primaryGreen.withOpacity(0.12),
    highlightColor: primaryGreen.withOpacity(0.08),
  );

  // ── Dark Theme ──────────────────────────────────────────────────────────
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryGreen,
      brightness: Brightness.dark,
    ).copyWith(
      primary: primaryGreen,
      onPrimary: onPrimary,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    scaffoldBackgroundColor: const Color(0xFF0D1A09),
  );

  // ── Severity color helper ─────────────────────────────────────────────────
  static Color severityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'low':
      case 'कम':
      case 'bajo':
        return severityLow;
      case 'moderate':
      case 'मध्यम':
      case 'moderado':
        return severityModerate;
      case 'high':
      case 'उच्च':
      case 'alto':
        return severityHigh;
      case 'critical':
      case 'गंभीर':
      case 'crítico':
        return severityCritical;
      default:
        return severityModerate;
    }
  }
}
