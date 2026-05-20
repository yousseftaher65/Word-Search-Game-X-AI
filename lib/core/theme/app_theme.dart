import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

/// AppTheme — centralized ThemeData for the "Neon Lexicon" design system.
///
/// Dark-mode only. All Material widgets automatically adopt the correct
/// colors so we never see default blue/white leaking through.
class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,

    // ── Color Scheme ────────────────────────────────────────
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSurface,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      tertiary: AppColors.tertiary,
      tertiaryContainer: AppColors.tertiaryContainer,
      onTertiaryContainer: AppColors.onTertiaryContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      onSurfaceVariant: AppColors.onSurfaceVariant,
      outline: AppColors.outline,
      outlineVariant: AppColors.outlineVariant,
      error: AppColors.error,
    ),

    // ── Scaffold & Canvas ──────────────────────────────────
    scaffoldBackgroundColor: AppColors.surface,
    canvasColor: AppColors.surface,

    // ── Typography ─────────────────────────────────────────
    textTheme: GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    ),

    // ── Remove Material defaults that break the design ─────
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,

    // ── AppBar ──────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),

    // ── Bottom Navigation ──────────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.surfaceContainerLow,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.onSurfaceVariant,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    // ── Icon ────────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: AppColors.onSurfaceVariant,
    ),

    // ── Progress Indicator ─────────────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
    ),

    // ── Divider — disabled per "No-Line" rule ──────────────
    dividerTheme: const DividerThemeData(
      color: Colors.transparent,
      thickness: 0,
    ),
  );
}
