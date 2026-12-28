import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/common/glass/glass_tabs.dart';
import 'package:voicerra/widgets/main/bar_card.dart';
import 'package:voicerra/widgets/main/bar_items.dart';

class BottomBar extends StatelessWidget {
  static const double mostWidth = 480;

  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const BottomBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GlassTabs(
      tabs: tabs,
      selected: selectedIndex,
      onChanged: onSelected,
      fallback: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Center(
          heightFactor: 1,
          child: SizedBox(
            width: mostWidth,
            height: 70,
            child: BarCard(
              child: BarItems(
                direction: Axis.horizontal,
                tabs: tabs,
                selectedIndex: selectedIndex,
                onSelected: onSelected,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
