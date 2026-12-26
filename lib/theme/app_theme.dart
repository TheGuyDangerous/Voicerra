import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';
import 'package:voicerra/theme/app_text_theme.dart';

ThemeData appTheme(ColorScheme colors) {
  return ThemeData(
    colorScheme: colors,
    fontFamily: 'Raleway',
    textTheme: appTextTheme(colors),
    scaffoldBackgroundColor: colors.surface,
    progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.tertiary),
    listTileTheme: const ListTileThemeData(dense: true),
    popupMenuTheme: PopupMenuThemeData(
      color: colors.onSecondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: brandGreen,
        foregroundColor: brandMint,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.onSurface,
        side: BorderSide(color: colors.inversePrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );
}
