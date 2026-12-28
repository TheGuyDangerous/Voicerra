import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

Widget notesTab(Widget page) {
  return TabNavigator(
    navigatorKey: GlobalKey<NavigatorState>(),
    isSelected: true,
    isLockable: true,
    page: page,
  );
}
