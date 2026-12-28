import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

Color withHue(Color color, double hue) {
  final start = Hct.fromInt(color.toARGB32());
  final wantedChroma = start.chroma * 0.8;
  double tone = start.tone;
  while (tone > 88 && Hct.from(hue, start.chroma, tone).chroma < wantedChroma) {
    tone--;
  }
  return Color(Hct.from(hue, start.chroma, tone).toInt());
}
