import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/main/listening_pill.dart';
import 'package:voicerra/widgets/main/listening_strip.dart';
import 'package:voicerra/widgets/main/side_bar_layout.dart';
import 'package:voicerra/widgets/main/side_tabs.dart';

class SideBar extends StatelessWidget {
  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onOpenHome;

  const SideBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    required this.onOpenHome,
  });

  @override
  Widget build(BuildContext context) {
    final listening = ListeningController.instance;

    return SafeArea(
      right: false,
      minimum: const EdgeInsets.symmetric(vertical: 16),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: SizedBox(
          width: 70,
          child: CustomMultiChildLayout(
            delegate: SideBarLayout(),
            children: [
              LayoutId(
                id: SideBarPart.tabs,
                child: SideTabs(
                  tabs: tabs,
                  selectedIndex: selectedIndex,
                  onSelected: onSelected,
                ),
              ),
              LayoutId(
                id: SideBarPart.pill,
                child: ListeningStrip(
                  controller: listening,
                  child: ListeningPill(
                    controller: listening,
                    onTap: onOpenHome,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
