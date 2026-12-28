import 'package:material_ui/material_ui.dart';

Map<String, Object?> nativeLook(BuildContext context) {
  final colors = Theme.of(context).colorScheme;

  return {
    'isDark': colors.brightness == Brightness.dark,
    'isRightToLeft': Directionality.of(context) == TextDirection.rtl,
    'tint': colors.primary.toARGB32(),
  };
}

Map<String, Object?> iconLook(IconData icon) => {
  'code': icon.codePoint,
  'family': icon.fontPackage == null
      ? icon.fontFamily
      : 'packages/${icon.fontPackage}/${icon.fontFamily}',
};
