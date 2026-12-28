import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/copy_button.dart';

class SpokenText extends StatelessWidget {
  final String text;

  const SpokenText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText(text, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Transform.translate(
          offset: const Offset(-12, 0),
          child: CopyButton(text: text),
        ),
      ],
    );
  }
}
