import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/green_colors.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/with_hue.dart';

ColorScheme appColors(Look look, ColorTheme theme, Brightness brightness) {
  final green = _greenColors(look, brightness);
  if (theme == ColorTheme.green) return green;
  final hue = theme.hue;

  return green.copyWith(
    primary: withHue(green.primary, hue),
    onPrimary: withHue(green.onPrimary, hue),
    primaryContainer: withHue(green.primaryContainer, hue),
    onPrimaryContainer: withHue(green.onPrimaryContainer, hue),
    secondary: withHue(green.secondary, hue),
    onSecondary: withHue(green.onSecondary, hue),
    surface: withHue(green.surface, hue),
    onSurface: withHue(green.onSurface, hue),
    onSurfaceVariant: withHue(green.onSurfaceVariant, hue),
    surfaceContainer: withHue(green.surfaceContainer, hue),
    surfaceContainerHigh: withHue(green.surfaceContainerHigh, hue),
    surfaceContainerHighest: withHue(green.surfaceContainerHighest, hue),
    outline: withHue(green.outline, hue),
    outlineVariant: withHue(green.outlineVariant, hue),
  );
}

ColorScheme _greenColors(Look look, Brightness brightness) {
  if (brightness == Brightness.light) return lightGreenColors;
  if (look == Look.calm) return darkGreenColors;
  return darkGreenColors.copyWith(
    primary: const Color(0xffa9efd6),
    onPrimary: const Color(0xff00382b),
  );
}
