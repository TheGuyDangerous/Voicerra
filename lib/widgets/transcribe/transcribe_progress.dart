import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/section_title.dart';

class TranscribeProgress extends StatelessWidget {
  final double progress;
  final VoidCallback onStop;

  const TranscribeProgress({
    super.key,
    required this.progress,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          text: 'Writing the text',
          detail: '${(progress * 100).clamp(0, 100).round()}%',
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
          backgroundColor: Theme.of(context).colorScheme.outlineVariant,
          value: progress,
        ),
        const SizedBox(height: 16),
        OutlinedButton(onPressed: onStop, child: const Text('Stop')),
      ],
    );
  }
}
