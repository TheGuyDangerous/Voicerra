import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/phone_models.dart';
import 'package:voicerra/services/models/voice_models.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/voice/order_problem.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

Future<MadeAudio?> makeAudio(
  BuildContext context, {
  required VoiceController controller,
  ModelDownloads? downloads,
}) async {
  FocusManager.instance.primaryFocus?.unfocus();
  if (controller.text.isEmpty) {
    showMessage(context, 'Write or paste a text first.');
    return null;
  }
  final order = controller.order;
  final kind = order.kind(canReadHindi: canReadHindiInOwnVoice);
  final problem = orderProblem(order, canReadHindi: canReadHindiInOwnVoice);
  if (kind == null || problem != null) {
    showMessage(context, problem!);
    return null;
  }
  if (!await askForModel(context, voiceModels[kind]!, downloads)) return null;
  MadeAudio? audio;
  await MicrophoneTurn.instance.stopListening();
  if (!context.mounted) return null;
  await attempt(
    context,
    () async => audio = await controller.make(kind),
    onError: 'The audio could not be made. Please try again.',
  );
  return audio;
}
