/// AppSpacing — consistent spacing scale used across the app.
/// Based on a 4px base unit with intentional jumps for visual rhythm.
///
/// DESIGN.md asymmetric margin rule: use [md] left, [lg] right.
class AppSpacing {
  AppSpacing._();

  /// 4px — tight gaps (between chips, inline elements).
  static const double xs = 4.0;

  /// 8px — chip spacing, icon gaps, small internal padding.
  static const double sm = 8.0;

  /// 12px — button internal padding, card content padding.
  static const double md = 12.0;

  /// 16px — standard section gaps, card rounding (lg), grid container padding.
  static const double lg = 16.0;

  /// 24px — left margin (asymmetric layout), vertical section breaks.
  static const double xl = 24.0;

  /// 32px — right margin (asymmetric layout), major vertical breaks.
  static const double xxl = 32.0;

  /// 48px — hero spacing, large section separators.
  static const double xxxl = 48.0;

  // ── Asymmetric margins (DESIGN.md §6) ───────────────────────

  /// Left page margin — 24px.
  static const double pageLeft = 24.0;

  /// Right page margin — 32px.
  static const double pageRight = 32.0;

  /// Top page margin.
  static const double pageTop = 16.0;

  // ── Rounding ────────────────────────────────────────────────

  /// Small rounding — chips, badges. 4px.
  static const double radiusSm = 4.0;

  /// Medium rounding — grid tiles. 12px.
  static const double radiusMd = 12.0;

  /// Large rounding — cards, containers, buttons. 16px.
  static const double radiusLg = 16.0;

  /// Full pill rounding — timer pill, tags. 24px.
  static const double radiusFull = 24.0;
}
