import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/spoken_names.dart';
import 'package:voicerra/utils/text_when.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class RecentCard extends StatelessWidget {
  final SavedText text;
  final VoidCallback onTap;

  const RecentCard({super.key, required this.text, required this.onTap});

  String get _label {
    if (text.title.isNotEmpty) return text.title;
    return text.languages.isEmpty ? 'Speech' : spokenNames(text.languages);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final when = textWhen(text);

    return StudioCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 12,
              runSpacing: 2,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Text(
                  _label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                ),
                Text(
                  '$when  ·  ${formatTime(text.length)}',
                  style: theme.textTheme.titleSmall,
                ),
              ],
            ),
          ),
          Text(
            text.opening,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
        ],
      ),
    );
  }
}
