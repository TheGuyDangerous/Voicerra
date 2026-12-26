import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:voicerra/utils/messages.dart';

const String microphoneDenied =
    'Voicerra cannot hear you. Allow the microphone in Settings.';
const String speechDenied =
    'Voicerra cannot listen. Allow the microphone and speech recognition in '
    'Settings.';

Future<bool> askForMicrophone(BuildContext context) async {
  final status = await Permission.microphone.request();
  if (status.isGranted) return true;
  if (context.mounted) showPermissionMessage(context, microphoneDenied);
  return false;
}

void showPermissionMessage(BuildContext context, String message) {
  showMessage(
    context,
    message,
    action: const SnackBarAction(label: 'Settings', onPressed: openAppSettings),
  );
}
