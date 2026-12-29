import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

Widget notesTab(Widget page) {
  return TabNavigator(
    navigatorKey: GlobalKey<NavigatorState>(),
    isSelected: true,
    tab: AppTab(
      label: 'Notes',
      icon: Icons.note,
      page: page,
      isList: true,
      isLockable: true,
    ),
  );
}
