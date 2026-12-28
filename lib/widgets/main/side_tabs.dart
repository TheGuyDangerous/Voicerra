import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/common/glass/glass_surface.dart';
import 'package:voicerra/widgets/main/bar_card.dart';
import 'package:voicerra/widgets/main/bar_items.dart';

class SideTabs extends StatelessWidget {
  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const SideTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final items = BarItems(
      direction: Axis.vertical,
      tabs: tabs,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
    );

    return SizedBox(
      height: 62.0 * tabs.length + 8,
      child: GlassSurface(
        fallback: BarCard(child: items),
        child: items,
      ),
    );
  }
}
