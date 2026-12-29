import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/main/bottom_bar_item.dart';

class BarItems extends StatelessWidget {
  final Axis direction;
  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const BarItems({
    super.key,
    required this.direction,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: direction,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, tab) in tabs.indexed)
          Expanded(
            child: BottomBarItem(
              label: tab.label,
              icon: LiquidGlass.isAvailable
                  ? tab.glassIcon ?? tab.icon
                  : tab.icon,
              isSelected: index == selectedIndex,
              onTap: () => onSelected(index),
            ),
          ),
      ],
    );
  }
}
