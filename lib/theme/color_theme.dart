import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

enum ColorTheme {
  green('Green', Color(0xff006a53)),
  ocean('Ocean', Color(0xff006494)),
  indigo('Indigo', Color(0xff585797)),
  plum('Plum', Color(0xff824b75)),
  clay('Clay', Color(0xff8f4c27)),
  amber('Amber', Color(0xff785800));

  final String label;
  final Color source;

  const ColorTheme(this.label, this.source);

  double get hue => Hct.fromInt(source.toARGB32()).hue;
}
