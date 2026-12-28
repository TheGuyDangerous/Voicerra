import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';

class LookController with ChangeNotifier {
  static const String _lookKey = 'look';
  static const String _colorKey = 'color_theme';
  static const String _modeKey = 'theme_mode';

  Look _look = Look.calm;
  ColorTheme _colorTheme = ColorTheme.green;
  ThemeMode _mode = ThemeMode.system;

  Look get look => _look;
  ColorTheme get colorTheme => _colorTheme;
  ThemeMode get mode => _mode;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _look = Look.values.asNameMap()[prefs.getString(_lookKey)] ?? _look;
    _colorTheme =
        ColorTheme.values.asNameMap()[prefs.getString(_colorKey)] ??
        _colorTheme;
    _mode = ThemeMode.values.asNameMap()[prefs.getString(_modeKey)] ?? _mode;
    notifyListeners();
  }

  Future<void> setLook(Look look) {
    _look = look;
    return _store(_lookKey, look);
  }

  Future<void> setColorTheme(ColorTheme colorTheme) {
    _colorTheme = colorTheme;
    return _store(_colorKey, colorTheme);
  }

  Future<void> setMode(ThemeMode mode) {
    _mode = mode;
    return _store(_modeKey, mode);
  }

  Future<void> _store(String key, Enum choice) async {
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, choice.name);
  }
}
