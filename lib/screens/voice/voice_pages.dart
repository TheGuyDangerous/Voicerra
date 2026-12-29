import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/screens/voice/own_voice_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/voice/voice_choice.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> openVoice(BuildContext context, String title, String text) async {
  if (text.trim().isEmpty) return showMessage(context, 'There is no text yet.');
  await openEntry<void>(
    context,
    entry: 'voice',
    builder: (_) => VoiceScreen(source: SourceText(title, text)),
  );
}

Future<void> openAudio(
  BuildContext context,
  MadeAudio audio, {
  Duration start = Duration.zero,
  bool startsPlaying = false,
}) {
  return openEntry<void>(
    context,
    entry: audio.path,
    builder: (_) =>
        AudioScreen(audio: audio, start: start, startsPlaying: startsPlaying),
  );
}

Future<void> makeOwnVoice(
  BuildContext context, {
  required VoiceChoice choice,
  SpeechEngine? speech,
  ModelDownloads? downloads,
}) async {
  final voice = await openEntry<Voice>(
    context,
    entry: 'own voice',
    builder: (_) => OwnVoiceScreen(engine: speech, downloads: downloads),
  );
  if (voice == null || !context.mounted) return;
  await choice.load();
  await choice.choose(voice);
  if (context.mounted) showMessage(context, '${voice.name} is ready to read.');
}
