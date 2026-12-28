import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/recording/text/mark_flag.dart';

class CalmPiece extends StatelessWidget {
  final Duration start;
  final Widget words;
  final bool hasMark;
  final bool isSpoken;
  final bool isNext;

  const CalmPiece({
    super.key,
    required this.start,
    required this.words,
    required this.hasMark,
    required this.isSpoken,
    required this.isNext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final restColor = isNext ? colors.outline : colors.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Row(
            spacing: 8,
            children: [
              Text(formatTime(start), style: theme.textTheme.bodySmall),
              if (hasMark) const MarkFlag(),
            ],
          ),
          DefaultTextStyle.merge(
            style: theme.textTheme.titleLarge?.copyWith(
              color: isSpoken ? colors.primary : restColor,
            ),
            child: words,
          ),
        ],
      ),
    );
  }
}
