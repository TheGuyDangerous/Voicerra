import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/live_reading.dart';
import 'package:voicerra/screens/voice/make_audio.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/prepare_playing.dart';

Future<void> readAloud(
  BuildContext context, {
  required VoiceController controller,
  ModelDownloads? downloads,
}) async {
  final audio = await makeAudio(
    context,
    controller: controller,
    downloads: downloads,
  );
  final live = controller.live;
  final handOver = audio == null ? null : live.handOver();
  await controller.loadMade();
  final start = await handOver;
  if (audio == null || start == null || !context.mounted) return;
  final startsPlaying = !live.isPaused;
  live.stop();
  final isOnTop = ModalRoute.of(context)?.isCurrent ?? true;
  if (!isOnTop) return showMessage(context, 'Your audio is ready.');
  await openAudio(context, audio, start: start, startsPlaying: startsPlaying);
  await controller.loadMade();
}

Future<void> openMade(
  BuildContext context,
  VoiceController controller,
  MadeAudio audio,
) async {
  await openAudio(context, audio);
  await controller.loadMade();
}

Future<void> pauseReading(BuildContext context, LiveReading live) =>
    attempt(context, () async {
      if (live.isPaused) await preparePlaying();
      live.toggle();
    }, onError: 'This audio could not be played.');
