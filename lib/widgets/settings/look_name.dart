import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';

String lookName(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final color = LookScope.of(context).colorTheme.label;
  return '${isDark ? 'Dark' : 'Light'}, $color';
}
