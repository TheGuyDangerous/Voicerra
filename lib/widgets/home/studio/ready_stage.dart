import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/home/studio/quiet_wave.dart';

class ReadyStage extends StatelessWidget {
  final SpokenLanguage language;
  final VoidCallback onTap;

  const ReadyStage({super.key, required this.language, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return StageCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          StageText(
            title: 'Tap and talk',
            subtitle: '${language.name}. It listens until you tap again.',
          ),
          const QuietWave(),
        ],
      ),
    );
  }
}
