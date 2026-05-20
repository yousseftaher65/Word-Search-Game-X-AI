import 'package:flutter/material.dart';

/// AppColors — "The Neon Lexicon" dark-mode palette.
/// Single source of truth. Mapped directly from DESIGN.md §2.
///
/// Rules:
/// - No pure black (#000000) or pure white (#FFFFFF).
/// - No 1px borders — use tonal surface shifts instead.
/// - Glassmorphism: use [surfaceVariant] at 60% opacity + backdrop blur.
class AppColors {
  AppColors._();

  // ── Core Brand ──────────────────────────────────────────────

  /// Neon green — selected tiles, primary CTAs, active accents.
  static const Color primary = Color(0xFF44F693);

  /// Gradient endpoint for primary buttons (135° from primary → this).
  static const Color primaryContainer = Color(0xFF00D97A);

  /// Text on primary-colored surfaces (dark green on neon green).
  static const Color onPrimary = Color(0xFF00391C);

  // ── Secondary (Steel Blue) ──────────────────────────────────

  /// Info accents, hint button, secondary actions.
  static const Color secondary = Color(0xFF4FC3F7);

  /// Secondary button backgrounds.
  static const Color secondaryContainer = Color(0xFF0375B2);

  /// Text on secondary container surfaces.
  static const Color onSecondaryContainer = Color(0xFFD1EAFF);

  // ── Tertiary (Gold / Rewards) ───────────────────────────────

  /// Score accents, warm highlights.
  static const Color tertiary = Color(0xFFFFB74D);

  /// Active chips, found-word rewards, currency.
  static const Color tertiaryContainer = Color(0xFFFAAF00);

  /// Text on gold/amber surfaces.
  static const Color onTertiaryContainer = Color(0xFF3A2000);

  // ── Surfaces & Backgrounds ──────────────────────────────────
  // Ordered from darkest (deepest inset) to lightest (highest elevation).

  /// Grid background — the deepest inset layer.
  static const Color surfaceContainerLowest = Color(0xFF0A0F12);

  /// Slightly dimmer than surface — used for subtle dimming.
  static const Color surfaceDim = Color(0xFF0C1114);

  /// Primary page background.
  static const Color surface = Color(0xFF0F1417);

  /// Subtle tonal separation between sections.
  static const Color surfaceContainerLow = Color(0xFF141A1D);

  /// UI panels, clue cards, stat containers.
  static const Color surfaceContainer = Color(0xFF1B2023);

  /// Default grid tile background, timer pill, input fields.
  static const Color surfaceContainerHigh = Color(0xFF262B2E);

  /// Active modals, drawers, elevated overlays.
  static const Color surfaceContainerHighest = Color(0xFF313539);

  /// Glassmorphism base — use at 60% opacity with backdrop blur(12px).
  static const Color surfaceVariant = Color(0xFF313539);

  // ── Typography Colors ───────────────────────────────────────

  /// Primary body text (light on dark).
  static const Color onSurface = Color(0xFFDFE3E7);

  /// Secondary/muted text, metadata, timestamps.
  static const Color onSurfaceVariant = Color(0xFFBEC8CD);

  // ── UI Boundaries ───────────────────────────────────────────

  /// Disabled states, inactive controls.
  static const Color outline = Color(0xFF73777B);

  /// Ghost borders — use at 15% opacity, NEVER 100%.
  static const Color outlineVariant = Color(0xFF3C4A3E);

  // ── Semantic ────────────────────────────────────────────────

  /// Error states.
  static const Color error = Color(0xFFF28B82);
}
