import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';
import 'package:voicerra/widgets/recording/trim_sheet.dart';

Future<bool> renameRecording(
  BuildContext context,
  RecordingController controller,
) async {
  final title = await showTitleSheet(
    context,
    heading: 'Rename',
    label: 'New Name',
    initial: controller.recording.title,
  );
  final name = title?.trim() ?? '';
  if (name.isEmpty || name == controller.recording.title) return false;
  if (!context.mounted) return false;
  return _succeeds(
    context,
    () => controller.rename(name),
    onError: 'The recording could not be renamed.',
  );
}

Future<bool> trimRecording(
  BuildContext context,
  RecordingController controller,
) async {
  await controller.player.pause();
  if (!context.mounted) return false;
  final sheet = TrimSheet(player: controller.player);
  final part = await showAppSheet<(Duration, Duration)>(context, sheet);
  if (part == null || !context.mounted) return false;
  return _succeeds(
    context,
    () => controller.trim(part.$1, part.$2),
    onError: 'The recording could not be trimmed.',
  );
}

Future<void> deleteRecording(
  BuildContext context,
  RecordingController controller,
) async {
  final hasText =
      controller.pieces.isNotEmpty || controller.step == RecordingStep.waiting;
  final isSure = hasText
      ? await confirmDelete(
          context,
          question: 'Delete the recording and its text for good ?',
        )
      : await confirmDelete(context);
  if (!isSure || !context.mounted) return;
  final isDeleted = await _succeeds(
    context,
    controller.delete,
    onError: 'The recording could not be deleted.',
  );
  if (isDeleted && context.mounted) Navigator.pop(context);
}

Future<bool> _succeeds(
  BuildContext context,
  Future<void> Function() change, {
  required String onError,
}) async {
  bool isDone = false;
  await attempt(context, () async {
    await change();
    isDone = true;
  }, onError: onError);
  return isDone;
}
