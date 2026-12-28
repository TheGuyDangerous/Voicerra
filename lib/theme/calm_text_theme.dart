import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/plain_figures.dart';

TextStyle _letters(double size, Color color, {double height = 1}) {
  return TextStyle(
    fontFamily: 'BebasNeue',
    fontSize: size,
    height: height,
    color: color,
  );
}

TextStyle _words(double size, FontWeight weight, double height, Color color) {
  return TextStyle(
    fontFamily: 'Raleway',
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: 0,
    color: color,
    fontFeatures: plainFigures,
  );
}

TextTheme calmTextTheme(ColorScheme colors) {
  final strong = colors.onSurface;
  final quiet = colors.onSurfaceVariant;

  return TextTheme(
    displayLarge: _letters(112, strong, height: 0.86),
    displayMedium: _letters(62, strong, height: 0.96),
    displaySmall: _letters(34, strong),
    headlineLarge: _letters(42, strong),
    headlineSmall: _letters(24, strong),
    headlineMedium: _words(26, FontWeight.w500, 1.4, strong),
    titleLarge: _words(20, FontWeight.w500, 1.5, strong),
    titleMedium: _words(16, FontWeight.w600, 1.35, strong),
    titleSmall: _words(14, FontWeight.w600, 1.35, strong),
    bodyLarge: _words(16, FontWeight.w500, 1.5, strong),
    bodyMedium: _words(14, FontWeight.w500, 1.4, quiet),
    bodySmall: _words(13, FontWeight.w500, 1.35, quiet),
    labelLarge: _words(15, FontWeight.w600, 1.2, strong),
  );
}
