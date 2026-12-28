import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_controller.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts calm, green and like the phone', () async {
    final controller = LookController();
    await controller.load();

    expect(controller.look, Look.calm);
    expect(controller.colorTheme, ColorTheme.green);
    expect(controller.mode, ThemeMode.system);
  });

  test('all choices are there at the next start', () async {
    final controller = LookController();
    await controller.setLook(Look.studio);
    await controller.setColorTheme(ColorTheme.plum);
    await controller.setMode(ThemeMode.light);

    final next = LookController();
    await next.load();

    expect(next.look, Look.studio);
    expect(next.colorTheme, ColorTheme.plum);
    expect(next.mode, ThemeMode.light);
  });

  test('a choice that no longer exists is ignored', () async {
    SharedPreferences.setMockInitialValues({'color_theme': 'gone'});
    final controller = LookController();
    await controller.load();

    expect(controller.colorTheme, ColorTheme.green);
  });
}
