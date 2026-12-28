import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class StopButton extends StatelessWidget {
  final VoidCallback onTap;

  const StopButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return HeaderButton(
      icon: Icons.stop_rounded,
      tooltip: 'Stop and save',
      isActive: true,
      onTap: onTap,
    );
  }
}
