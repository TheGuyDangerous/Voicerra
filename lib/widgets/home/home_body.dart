import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/home/accuracy_glass.dart';
import 'package:voicerra/widgets/home/home_header.dart';
import 'package:voicerra/widgets/home/shortcut_list.dart';

class HomeBody extends StatelessWidget {
  final bool isListening;
  final double confidence;
  final VoidCallback onMicTap;

  const HomeBody({
    super.key,
    required this.isListening,
    required this.confidence,
    required this.onMicTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeHeader(isListening: isListening, onTap: onMicTap),
        const ShortcutList(),
        const SizedBox(height: 40),
        Flexible(
          child: AccuracyGlass(
            isListening: isListening,
            confidence: confidence,
          ),
        ),
      ],
    );
  }
}
