import 'package:material_ui/material_ui.dart';

TextTheme appTextTheme(ColorScheme colors) {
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
    displayLarge: TextStyle(
      fontSize: 38,
      fontWeight: FontWeight.bold,
      color: colors.onSurface,
    ),
    titleLarge: TextStyle(fontSize: 24, color: colors.onSurface),
    titleMedium: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w500,
      color: colors.onSurface,
    ),
    titleSmall: const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFF777777),
    ),
    bodyLarge: TextStyle(fontSize: 16, color: colors.onSurface),
    bodyMedium: TextStyle(fontSize: 14, color: colors.onSurface),
  );
}
