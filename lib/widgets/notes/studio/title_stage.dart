import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/utils/note_detail.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/notes/note_field.dart';

class TitleStage extends StatelessWidget {
  final NoteController controller;

  const TitleStage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NoteField(
            controller: controller.fields.title,
            hint: 'Title',
            style: theme.textTheme.headlineMedium?.copyWith(color: color),
            hintColor: color.withValues(alpha: 0.7),
            isLocked: false,
          ),
          Text(
            studioNoteDetail(controller.note),
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
