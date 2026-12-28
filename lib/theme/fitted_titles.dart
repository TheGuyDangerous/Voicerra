import 'dart:math';

import 'package:material_ui/material_ui.dart';

const double _fullWidth = 412;
const double _mostGrowth = 1.15;

TextTheme fittedTitles(TextTheme theme, Size screen, TextScaler scaler) {
  final fit = min(1.0, screen.shortestSide / _fullWidth);
  TextStyle? fitted(TextStyle? style) {
    final size = style?.fontSize;
    if (size == null) return style;
    final growth = scaler.scale(size) / size;
    final allowed = style!.fontFamily == 'BebasNeue' ? 1.0 : _mostGrowth;
    return style.copyWith(fontSize: size * fit * min(1, allowed / growth));
  }

  return theme.copyWith(
    displayLarge: fitted(theme.displayLarge),
    displayMedium: fitted(theme.displayMedium),
    displaySmall: fitted(theme.displaySmall),
    headlineLarge: fitted(theme.headlineLarge),
    headlineMedium: fitted(theme.headlineMedium),
    headlineSmall: fitted(theme.headlineSmall),
    titleLarge: fitted(theme.titleLarge),
  );
}
