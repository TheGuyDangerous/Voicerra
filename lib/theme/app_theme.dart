import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';
import 'package:voicerra/theme/button_themes.dart';
import 'package:voicerra/theme/calm_text_theme.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/glass_page_transitions.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/split_page_transitions.dart';
import 'package:voicerra/theme/studio_text_theme.dart';
import 'package:voicerra/utils/liquid_glass.dart';

ThemeData appTheme(Look look, ColorTheme colorTheme, Brightness brightness) {
  final colors = appColors(look, colorTheme, brightness);
  final text = look == Look.calm
      ? calmTextTheme(colors)
      : studioTextTheme(colors);

  return ThemeData(
    colorScheme: colors,
    fontFamily: 'Raleway',
    pageTransitionsTheme: LiquidGlass.isAvailable
        ? const GlassPageTransitions()
        : const SplitPageTransitions(),
    textTheme: text,
    scaffoldBackgroundColor: colors.surface,
    listTileTheme: const ListTileThemeData(dense: true),
    dividerTheme: DividerThemeData(
      color: colors.outlineVariant,
      space: 1,
      thickness: 1,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.surfaceContainer,
      modalBarrierColor: Colors.black.withValues(alpha: 0.62),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    dialogTheme: const DialogThemeData(
      constraints: BoxConstraints(minWidth: 280, maxWidth: 560),
    ),
    filledButtonTheme: filledButtons(colors, text),
    outlinedButtonTheme: outlinedButtons(colors, text),
  );
}
