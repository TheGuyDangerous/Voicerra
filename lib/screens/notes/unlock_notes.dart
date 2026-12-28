import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> unlockNotes(BuildContext context) async {
  final result = await NotesLock.instance.unlock();
  if (!context.mounted) return;
  if (result == UnlockResult.failed) {
    showMessage(context, 'The notes stay locked. Try again in a moment.');
  }
  if (result == UnlockResult.noPhoneLock) {
    showMessage(
      context,
      'This phone has no screen lock any more, so the notes lock is off.',
    );
  }
}

Future<void> turnNotesLock(BuildContext context, bool isOn) async {
  final result = await NotesLock.instance.turn(isOn);
  if (!context.mounted) return;
  if (result == UnlockResult.failed) {
    showMessage(context, 'Nothing changed. Try again in a moment.');
  }
  if (result == UnlockResult.noPhoneLock && isOn) {
    showMessage(
      context,
      'This phone has no screen lock. Set one in the phone settings first.',
    );
  }
}
