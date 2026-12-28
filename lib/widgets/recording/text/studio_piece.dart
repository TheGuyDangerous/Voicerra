import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/recording/text/mark_flag.dart';

class StudioPiece extends StatelessWidget {
  final Duration start;
  final Widget words;
  final bool hasMark;
  final bool isSpoken;

  const StudioPiece({
    super.key,
    required this.start,
    required this.words,
    required this.hasMark,
    required this.isSpoken,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primaryContainer.withValues(alpha: 0.5);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSpoken ? color : null,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 3),
            constraints: BoxConstraints(
              minWidth: MediaQuery.textScalerOf(context).scale(34),
            ),
            child: Text(formatTime(start), style: theme.textTheme.titleSmall),
          ),
          Expanded(
            child: DefaultTextStyle.merge(
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
              child: words,
            ),
          ),
          if (hasMark) const MarkFlag(),
        ],
      ),
    );
  }
}
