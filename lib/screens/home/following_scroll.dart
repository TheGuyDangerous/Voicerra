import 'package:material_ui/material_ui.dart';

class FollowingScroll extends ScrollController {
  static const double _nearEnd = 40;

  void follow({bool fromAnywhere = false}) {
    if (positions.length != 1) return;
    if (fromAnywhere || position.extentAfter < _nearEnd) _showEnd(3);
  }

  void showStart() {
    if (positions.length == 1) jumpTo(0);
  }

  void _showEnd(int tries) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (positions.length != 1 || position.extentAfter == 0) return;
      jumpTo(position.maxScrollExtent);
      if (tries > 1) _showEnd(tries - 1);
    });
  }
}
