import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// AppTextStyles — dual-font strategy from DESIGN.md §3.
///
/// Display & Headlines → Space Grotesk (geometric, tech-precision).
/// Body & Labels → Plus Jakarta Sans (humanist, max readability).
///
/// Remember: Use high-contrast sizing. Large headlines + small body
/// with generous line-height (1.6) for "breathing room."
class AppTextStyles {
  AppTextStyles._();

  // ── DISPLAY & HEADLINES (Space Grotesk) ─────────────────────

  /// Score milestones, hero numbers. 3.5rem (56px).
  static TextStyle get displayLg => GoogleFonts.spaceGrotesk(
    fontSize: 56.0,
    fontWeight: FontWeight.bold,
    color: AppColors.onSurface,
    height: 1.1,
  );

  /// Level titles, category names, grid letters. 1.75rem (28px).
  static TextStyle get headlineMd => GoogleFonts.spaceGrotesk(
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.2,
  );

  /// Found word banner text, sub-headlines. 22px.
  static TextStyle get headlineSm => GoogleFonts.spaceGrotesk(
    fontSize: 22.0,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
    height: 1.2,
  );

  // ── BODY & LABELS (Plus Jakarta Sans) ───────────────────────

  /// Section headers, card titles. 18px.
  static TextStyle get titleMd => GoogleFonts.plusJakartaSans(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  /// Clue descriptions, instructions. 14px with generous line-height.
  static TextStyle get bodyMd => GoogleFonts.plusJakartaSans(
    fontSize: 14.0,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
    height: 1.6,
  );

  /// Metadata, timestamps, letter counts. 12px.
  static TextStyle get labelMd => GoogleFonts.plusJakartaSans(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariant,
  );

  /// Micro-labels, session IDs, energy cost. 10px.
  static TextStyle get labelSm => GoogleFonts.plusJakartaSans(
    fontSize: 10.0,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariant,
  );

  // ── GRID-SPECIFIC ───────────────────────────────────────────

  /// Letters inside the word search grid cells. 20px.
  /// Sized separately from headlineMd so grid can scale independently.
  static TextStyle get gridLetter => GoogleFonts.spaceGrotesk(
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );
}
