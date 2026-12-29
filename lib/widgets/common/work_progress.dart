import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/progress_line.dart';
import 'package:voicerra/widgets/common/section_title.dart';

class WorkProgress extends StatelessWidget {
  final String title;
  final String? detail;
  final double? progress;
  final String? message;
  final String button;
  final VoidCallback onButton;

  const WorkProgress({
    super.key,
    required this.title,
    required this.progress,
    required this.button,
    required this.onButton,
    this.detail,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(text: title, detail: detail),
        if (message != null) Text(message!, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        ProgressLine(progress: progress),
        const SizedBox(height: 16),
        ButtonBox(
          child: OutlinedButton(onPressed: onButton, child: Text(button)),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
