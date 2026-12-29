import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/message/message_action.dart';

const String microphoneDenied =
    'Voicerra cannot hear you. Allow the microphone in Settings.';

Future<bool> askForMicrophone(BuildContext context) async {
  if (MicrophoneTurn.instance.isRecording) {
    showMessage(context, MicrophoneTaken.message);
    return false;
  }
  final status = await Permission.microphone.request();
  if (status.isGranted) return true;
  if (context.mounted) showPermissionMessage(context, microphoneDenied);
  return false;
}

void showPermissionMessage(BuildContext context, String message) {
  showMessage(
    context,
    message,
    action: const MessageAction(label: 'Settings', onPressed: openAppSettings),
  );
}
