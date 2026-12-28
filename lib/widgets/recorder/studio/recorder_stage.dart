import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';
import 'package:voicerra/widgets/recorder/live_wave.dart';
import 'package:voicerra/widgets/recorder/recording_state.dart';
import 'package:voicerra/widgets/recorder/recording_time.dart';

class RecorderStage extends StatelessWidget {
  final RecorderController recorder;

  const RecorderStage({super.key, required this.recorder});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: RecordingTime(
                  recorder: recorder,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontSize: 64,
                    height: 1,
                    color: color,
                  ),
                ),
              ),
              ValueListenableBuilder(
                valueListenable: SpeechSettings.instance,
                builder: (context, language, _) =>
                    LanguageDisc(language: language, isBright: true),
              ),
            ],
          ),
          RecordingState(
            recorder: recorder,
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
          const SizedBox(height: 20),
          LiveWave(recorder: recorder, height: 116, color: color),
        ],
      ),
    );
  }
}
