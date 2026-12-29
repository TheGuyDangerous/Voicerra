import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/widgets/common/message/message_action.dart';
import 'package:voicerra/widgets/common/message/message_host.dart';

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

OverlayEntry? _shown;

void showMessage(
  BuildContext context,
  String message, {
  MessageAction? action,
}) => showMessageOn(
  Overlay.of(context, rootOverlay: true),
  message,
  action: action,
);

void showMessageOn(
  OverlayState overlay,
  String message, {
  MessageAction? action,
}) {
  _shown?.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => MessageHost(
      message: message,
      action: action,
      onGone: () => _hide(entry),
    ),
  );
  _shown = entry;
  overlay.insert(entry);
}

void _hide(OverlayEntry entry) {
  if (entry != _shown) return;
  entry.remove();
  _shown = null;
}

void showDeleted(
  BuildContext context,
  String message, {
  required VoidCallback onUndo,
}) {
  final undo = MessageAction(label: 'Undo', onPressed: onUndo);
  showMessage(context, message, action: undo);
}
