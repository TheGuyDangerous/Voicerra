import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/fitted_titles.dart';

void main() {
  const theme = TextTheme(
    displayMedium: TextStyle(fontFamily: 'BebasNeue', fontSize: 60),
    headlineMedium: TextStyle(fontFamily: 'Raleway', fontSize: 26),
    bodyMedium: TextStyle(fontFamily: 'Raleway', fontSize: 14),
  );

  double shown(TextStyle? style, double scale) => style!.fontSize! * scale;

  test('big titles follow the width of the phone, not its text size', () {
    for (final scale in [1.0, 1.3, 2.0]) {
      final scaler = TextScaler.linear(scale);
      final wide = fittedTitles(theme, const Size(412, 915), scaler);
      final small = fittedTitles(theme, const Size(360, 740), scaler);
      expect(shown(wide.displayMedium, scale), closeTo(60, 0.01));
      expect(shown(small.displayMedium, scale), closeTo(52.4, 0.1));
    }
  });

  test('text to read still grows with the setting of the phone', () {
    const scaler = TextScaler.linear(1.3);
    final fitted = fittedTitles(theme, const Size(412, 915), scaler);
    expect(shown(fitted.headlineMedium, 1.3), closeTo(26 * 1.15, 0.01));
    expect(fitted.bodyMedium, theme.bodyMedium);
  });

  test('titles grow a little on a tablet', () {
    const size = Size(1210, 834);
    final fitted = fittedTitles(theme, size, TextScaler.noScaling);
    expect(shown(fitted.displayMedium, 1), closeTo(67.2, 0.01));
    expect(fitted.bodyMedium, theme.bodyMedium);
  });
}
