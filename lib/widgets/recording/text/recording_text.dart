import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/recording/text/missing_text.dart';
import 'package:voicerra/widgets/recording/text/reading_choice.dart';
import 'package:voicerra/widgets/recording/text/recording_pieces.dart';
import 'package:voicerra/widgets/recording/text/write_text_button.dart';
import 'package:voicerra/widgets/recording/text/wrong_language_button.dart';
import 'package:voicerra/widgets/texts/job_progress.dart';

class RecordingText extends StatelessWidget {
  final RecordingController controller;
  final RecordingActions actions;

  const RecordingText({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final job = controller.job;
    final text = controller.text;
    final isTranslated = controller.translation?.isShown ?? false;
    final step = controller.step;
    final canWrite =
        step != RecordingStep.waiting && step != RecordingStep.written;

    return SliverMainAxisGroup(
      slivers: [
        if (job != null) SliverToBoxAdapter(child: JobProgress(job: job)),
        if (job == null && text == null)
          SliverToBoxAdapter(child: MissingText(controller: controller)),
        if (job == null && text != null)
          SliverToBoxAdapter(
            child: ReadingChoice(
              controller: controller,
              text: text,
              actions: actions,
            ),
          ),
        if (job == null && canWrite)
          SliverToBoxAdapter(
            child: WriteTextButton(
              step: step,
              hasPart: controller.pieces.isNotEmpty,
              onTap: actions.onWriteText,
            ),
          ),
        if (job == null && step == RecordingStep.written && !isTranslated)
          SliverToBoxAdapter(
            child: WrongLanguageButton(onTap: actions.onWriteAgain),
          ),
        if (controller.pieces.isNotEmpty)
          RecordingPieces(controller: controller),
      ],
    );
  }
}
