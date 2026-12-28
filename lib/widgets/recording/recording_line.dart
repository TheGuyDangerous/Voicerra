import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/recording/more_sheet.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';

class RecordingLine extends StatelessWidget {
  final Recording recording;
  final RecordingActions actions;
  final bool hasText;

  const RecordingLine({
    super.key,
    required this.recording,
    required this.actions,
    required this.hasText,
  });

  void _showMore(BuildContext context) => showAppSheet<void>(
    context,
    MoreSheet(title: recording.title, actions: actions, hasText: hasText),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final when = formatSpokenAt(recording.recordedAt, DateTime.now());
    final count = recording.marks.length;
    final marks = count == 1 ? '1 mark' : '$count marks';

    return Row(
      children: [
        Expanded(
          child: Text(
            count == 0 ? when : '$when, $marks',
            style: theme.textTheme.bodyMedium,
          ),
        ),
        IconButton(
          onPressed: () => _showMore(context),
          tooltip: 'More',
          alignment: Alignment.centerRight,
          padding: EdgeInsets.zero,
          color: theme.colorScheme.onSurfaceVariant,
          icon: const Icon(Iconsax.more_copy, size: 24),
        ),
      ],
    );
  }
}
