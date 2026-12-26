import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/main/bottom_bar_item.dart';

class BottomBar extends StatelessWidget {
  static const Map<String, IconData> _tabs = {
    'Home': Icons.home_outlined,
    'Transcribe': FluentIcons.mic_16_regular,
    'Recorder': FluentIcons.record_12_regular,
    'Notes': Iconsax.note_copy,
  };

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const BottomBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Material(
        elevation: 10,
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.outline,
        child: SizedBox(
          height: 70,
          child: Row(
            children: [
              for (final (index, tab) in _tabs.entries.indexed)
                Expanded(
                  child: BottomBarItem(
                    label: tab.key,
                    icon: tab.value,
                    isSelected: index == selectedIndex,
                    onTap: () => onSelected(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
