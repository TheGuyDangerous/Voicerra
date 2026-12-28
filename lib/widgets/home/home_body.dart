import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/home/home_header.dart';
import 'package:voicerra/widgets/home/listening_glass.dart';
import 'package:voicerra/widgets/home/shortcut_list.dart';

class HomeBody extends StatelessWidget {
  final ListeningController controller;
  final VoidCallback onMicTap;

  const HomeBody({super.key, required this.controller, required this.onMicTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeHeader(isListening: controller.isOn, onTap: onMicTap),
        const ShortcutList(),
        const SizedBox(height: 40),
        Flexible(
          child: ListeningGlass(
            step: controller.step,
            lastWords: controller.transcript.lastWords,
          ),
        ),
      ],
    );
  }
}
