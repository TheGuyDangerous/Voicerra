import 'dart:math';

import 'package:material_ui/material_ui.dart';

enum SideBarPart { tabs, pill }

class SideBarLayout extends MultiChildLayoutDelegate {
  static const double _gap = 12;

  @override
  void performLayout(Size size) {
    final space = BoxConstraints.loose(size);
    final tabs = layoutChild(SideBarPart.tabs, space);
    final pill = layoutChild(SideBarPart.pill, space);
    final middle = (size.height - tabs.height) / 2;
    final abovePill = size.height - pill.height - _gap - tabs.height;

    positionChild(SideBarPart.tabs, Offset(0, max(0, min(middle, abovePill))));
    positionChild(SideBarPart.pill, Offset(0, size.height - pill.height));
  }

  @override
  bool shouldRelayout(SideBarLayout oldDelegate) => false;
}
