import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/plain_figures.dart';

TextTheme studioTextTheme(ColorScheme colors) {
  return TextTheme(
    headlineLarge: TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: 42,
      color: colors.onSurface,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: 34,
      color: colors.onSurface,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: 26,
      color: colors.onSurface,
    ),
    displayLarge: TextStyle(
      fontSize: 38,
      fontWeight: FontWeight.bold,
      color: colors.onSurface,
    ),
    titleLarge: TextStyle(
      fontSize: 24,
      fontFeatures: plainFigures,
      color: colors.onSurface,
    ),
    titleMedium: TextStyle(
      fontSize: 17,
      fontFeatures: plainFigures,
      fontWeight: FontWeight.w500,
      color: colors.onSurface,
    ),
    titleSmall: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      fontFeatures: plainFigures,
      color: colors.onSurfaceVariant,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontFeatures: plainFigures,
      color: colors.onSurface,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontFeatures: plainFigures,
      color: colors.onSurface,
    ),
  );
}
