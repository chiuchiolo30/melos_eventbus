class DSSpacings {
  DSSpacings._();

  // ── Input (DSResponsive) ───────────────────────────────
  static const double inputAllDp        = 1.5;
  static const double inputHorizontalDp = 1.5;
  static const double inputVerticalDp   = 1.2;

  /// Espacio vertical entre inputs dentro de un formulario
  /// (≈ 1.2% de la diagonal).
  static const double inputGapDp = 1.2;

  // ── Input (AppTheme, px absolutos) ─────────────────────
  static const double inputHorizontalPx = 16.0;
  static const double inputVerticalPx   = 12.0;

  // ── Template / Layout (DSResponsive) ───────────────────
  /// Padding horizontal del template (≈ 5% del ancho).
  static const double templateHorizontalDp = 5.0;

  /// Espacio superior antes del logo (≈ 4% de la diagonal).
  static const double topGapDp = 4.0;

  /// Espacio entre secciones principales: logo→form, form→divider
  /// (≈ 3% de la diagonal).
  static const double sectionGapDp = 3.0;

  /// Espacio pequeño: divider→footer (≈ 1.5% de la diagonal).
  static const double smallGapDp = 1.5;

  // ── Divider (DSResponsive) ─────────────────────────────
  /// Padding horizontal del divider (≈ 1.2% de la diagonal).
  static const double dividerPaddingDp = 1.2;
}

