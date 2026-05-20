Rules:
- NEVER use MediaQuery directly in a widget's build() method more than once.
  Cache it via AppResponsive methods or a local final variable.
- Use AppResponsive.value() for layout decisions that differ per breakpoint.
- Use AppResponsive.scale() for all size values derived from the design spec.
- Use LayoutBuilder only when a widget's size depends on its parent's 
  constraints, not for global screen decisions.
- Use AppResponsive for global screen decisions.

Grid Cell Size (critical for the puzzle):
  // GOOD
  final cellSize = AppResponsive.value(
    context,
    mobile:  AppResponsive.scale(context, AppSizes.gridCellBase),
    tablet:  AppResponsive.scale(context, AppSizes.gridCellTablet),
    desktop: 52,
  );

Font Sizes — always go through AppResponsive.fontScale():
  // GOOD
  Text(
    AppStrings.Game.clueLabel,
    style: TextStyle(
      fontSize: AppResponsive.fontScale(context, 14),
    ),
  )

Responsive Layout Switching:
  // Use AppResponsive.value() to swap layout widgets
  AppResponsive.value(
    context,
    mobile:  const PuzzleGridMobile(),
    tablet:  const PuzzleGridTablet(),
  )