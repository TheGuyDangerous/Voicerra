import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/main/bottom_bar.dart';
import 'package:voicerra/widgets/main/listening_line.dart';
import 'package:voicerra/widgets/main/listening_strip.dart';

class PhoneBars extends StatelessWidget {
  final List<AppTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onOpenHome;

  const PhoneBars({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    required this.onOpenHome,
  });

  @override
  Widget build(BuildContext context) {
    final listening = ListeningController.instance;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListeningStrip(
          controller: listening,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: BottomBar.mostWidth),
            child: ListeningLine(controller: listening, onTap: onOpenHome),
          ),
        ),
        BottomBar(
          tabs: tabs,
          selectedIndex: selectedIndex,
          onSelected: onSelected,
        ),
      ],
    );
  }
}
