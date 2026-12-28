import 'package:intl/intl.dart';
import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/models/made_audio.dart';

List<AudioTag> audioTags(MadeAudio audio) => [
  AudioTag(AudioTagKind.title, audio.title),
  AudioTag(AudioTagKind.artist, '${audio.voiceName} (machine voice)'),
  const AudioTag(AudioTagKind.comment, 'Made by a machine with Voicerra'),
  const AudioTag(AudioTagKind.tool, 'Voicerra'),
  AudioTag(AudioTagKind.date, DateFormat('yyyy-MM-dd').format(audio.madeAt)),
];
