import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/widgets/common/work_progress.dart';

class TranslationProgress extends StatelessWidget {
  final TextTranslation translation;
  final VoidCallback onGoOn;

  const TranslationProgress({
    super.key,
    required this.translation,
    required this.onGoOn,
  });

  @override
  Widget build(BuildContext context) {
    final done = translation.done / translation.total;
    final percent = '${(done * 100).round()}%';
    final error = translation.error;

    if (translation.isWaiting) {
      return WorkProgress(
        title: 'Waiting',
        detail: percent,
        message: 'It goes on after the listening, writing or reading aloud.',
        progress: done,
        button: 'Stop',
        onButton: translation.cancel,
      );
    }
    if (translation.isWorking) {
      return WorkProgress(
        title: 'Translating',
        detail: percent,
        progress: done == 0 ? null : done,
        button: 'Stop',
        onButton: translation.cancel,
      );
    }
    return WorkProgress(
      title: 'Not finished',
      detail: percent,
      message: error,
      progress: done,
      button: error == null ? 'Go on' : 'Try again',
      onButton: onGoOn,
    );
  }
}
