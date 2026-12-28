import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';

void main() {
  double contrast(Color a, Color b) {
    final lights = [a.computeLuminance(), b.computeLuminance()];
    return (lights.reduce(max) + 0.05) / (lights.reduce(min) + 0.05);
  }

  List<Color> steps(ColorScheme colors) => [
    colors.primary,
    colors.primaryContainer,
    colors.onPrimaryContainer,
    colors.surface,
    colors.surfaceContainerHigh,
    colors.onSurface,
    colors.outline,
  ];

  double tone(Color color) => Hct.fromInt(color.toARGB32()).tone;

  for (final look in Look.values) {
    for (final brightness in Brightness.values) {
      final green = appColors(look, ColorTheme.green, brightness);
      for (final theme in ColorTheme.values) {
        final name = '${look.name} ${theme.name} ${brightness.name}';
        final colors = appColors(look, theme, brightness);

        test('$name can be read', () {
          for (final ground in [
            colors.surface,
            colors.surfaceContainer,
            colors.surfaceContainerHigh,
            colors.surfaceContainerHighest,
          ]) {
            for (final text in [
              colors.onSurface,
              colors.onSurfaceVariant,
              colors.primary,
              if (ground != colors.surfaceContainerHighest) colors.outline,
            ]) {
              expect(contrast(text, ground), greaterThanOrEqualTo(4.5));
            }
          }
          expect(
            contrast(colors.onPrimary, colors.primary),
            greaterThanOrEqualTo(4.5),
          );
          expect(
            contrast(colors.onPrimaryContainer, colors.primaryContainer),
            greaterThanOrEqualTo(4.5),
          );
        });

        test('$name has the steps of green', () {
          for (final (index, color) in steps(colors).indexed) {
            expect(tone(color), closeTo(tone(steps(green)[index]), 9));
          }
        });
      }
    }
  }
}
