import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/glass/glass_tabs.dart';
import 'package:voicerra/widgets/main/bottom_bar_item.dart';

class BottomBar extends StatelessWidget {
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
    final colors = Theme.of(context).colorScheme;
    final isStudio = LookScope.of(context).look == Look.studio;

    return GlassTabs(
      tabs: tabs,
      selected: selectedIndex,
      onChanged: onSelected,
      fallback: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Material(
          elevation: 6,
          color: colors.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: isStudio
                ? BorderSide(color: colors.outlineVariant)
                : BorderSide.none,
          ),
          child: SizedBox(
            height: 70,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, tab) in tabs.indexed)
                  Expanded(
                    child: BottomBarItem(
                      label: tab.label,
                      icon: tab.icon,
                      isSelected: index == selectedIndex,
                      onTap: () => onSelected(index),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
