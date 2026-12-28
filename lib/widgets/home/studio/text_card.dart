import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/copy_button.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class TextCard extends StatelessWidget {
  final String label;
  final String text;

  const TextCard({super.key, required this.label, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      padding: const EdgeInsets.fromLTRB(20, 8, 8, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              CopyButton(text: text),
            ],
          ),
          SelectableText(
            text,
            style: theme.textTheme.titleLarge?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }
}
