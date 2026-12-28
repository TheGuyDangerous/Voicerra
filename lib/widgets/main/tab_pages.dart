import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

class TabPages extends StatelessWidget {
  final List<AppTab> tabs;
  final List<GlobalKey<NavigatorState>> navigators;
  final int selectedIndex;

  const TabPages({
    super.key,
    required this.tabs,
    required this.navigators,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: selectedIndex,
      children: [
        for (final (index, tab) in tabs.indexed)
          TabNavigator(
            navigatorKey: navigators[index],
            isSelected: index == selectedIndex,
            tab: tab,
          ),
      ],
    );
  }
}
