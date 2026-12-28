import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/app_tabs.dart';
import 'package:voicerra/screens/main/main_screen_state.dart';

void showTab(BuildContext context, String label) {
  final main = context.findAncestorStateOfType<MainScreenState>();
  main?.select(appTabs.indexWhere((tab) => tab.label == label));
}
