import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/liquid_glass.dart';

const Size _size = Size(64, 56);
OutlinedBorder get _shape => LiquidGlass.isAvailable
    ? const StadiumBorder()
    : RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));

FilledButtonThemeData filledButtons(ColorScheme colors, TextTheme text) {
  return FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      minimumSize: _size,
      textStyle: text.titleMedium?.copyWith(
        fontFamily: 'Raleway',
        fontWeight: FontWeight.w700,
      ),
      shape: _shape,
    ),
  );
}

OutlinedButtonThemeData outlinedButtons(ColorScheme colors, TextTheme text) {
  return OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: colors.onSurface,
      minimumSize: _size,
      side: BorderSide(color: colors.outlineVariant),
      textStyle: text.titleMedium?.copyWith(fontFamily: 'Raleway'),
      shape: _shape,
    ),
  );
}
