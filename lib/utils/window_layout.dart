import 'package:material_ui/material_ui.dart';

enum WindowLayout {
  phone,
  medium,
  wide;

  static const double _leastWidth = 600;
  static const double _leastHeight = 560;
  static const double _wideWidth = 900;

  static WindowLayout of(BuildContext context) =>
      ofSize(MediaQuery.sizeOf(context));

  static WindowLayout ofSize(Size window) {
    if (window.width < _leastWidth || window.height < _leastHeight) {
      return phone;
    }
    return window.width < _wideWidth ? medium : wide;
  }

  int choose({required int phone, required int medium, required int wide}) =>
      switch (this) {
        WindowLayout.phone => phone,
        WindowLayout.medium => medium,
        WindowLayout.wide => wide,
      };

  static double listWidthOf(BuildContext context) =>
      (MediaQuery.sizeOf(context).width * 0.32).clamp(360, 420);
}
