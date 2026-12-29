import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/utils/window_layout.dart';

Future<void> attempt(
  BuildContext context,
  Future<void> Function() action, {
  required String onError,
}) async {
  try {
    await action();
  } on MicrophoneTaken {
    if (context.mounted) showMessage(context, MicrophoneTaken.message);
  } catch (_) {
    if (context.mounted) showMessage(context, onError);
  }
}

void showMessage(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  final isPhone = WindowLayout.of(context) == WindowLayout.phone;
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      action: action,
      persist: false,
      behavior: isPhone ? null : SnackBarBehavior.floating,
      width: isPhone ? null : 480,
    ),
  );
}

void showDeleted(
  BuildContext context,
  String message, {
  required VoidCallback onUndo,
}) {
  final undo = SnackBarAction(label: 'Undo', onPressed: onUndo);
  showMessage(context, message, action: undo);
}
