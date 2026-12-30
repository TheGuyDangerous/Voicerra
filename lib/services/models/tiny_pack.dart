import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/tiny_pack_list.dart';

const String _folder =
    'https://huggingface.co/TelegramMessenger/TinyASR/'
    'resolve/0b8ad96c026b90e3d47e20fa2b3d7b0c87a68239/models';
const String tinyModelFile = 'speech.tzf.gz';
const String tinyVoiceFile = 'silero_vad.onnx.gz';

final List<TinyPack> tinyPacks = [
  for (final line in tinyPackList.trim().split('\n')) TinyPack(line.split(' ')),
];

class TinyPack {
  final PhoneModel model;
  final Map<String, String> codes;

  TinyPack(List<String> parts)
    : model = _modelOf(parts),
      codes = {
        for (final pair in parts.skip(3))
          pair.split('=')[0]: pair.split('=')[1],
      };

  List<SpokenLanguage> get languages => codes.keys.map(languageOf).toList();

  static PhoneModel _modelOf(List<String> parts) {
    final [name, bytes, sha256, ...pairs] = parts;
    final names = [
      for (final pair in pairs) languageOf(pair.split('=')[0]).name,
    ].join(', ');
    return PhoneModel(
      id: 'tiny-asr-$name',
      name: 'Tiny ASR',
      icon: Iconsax.microphone_copy,
      use: 'Speech to text: $names',
      about: 'Tiny ASR by Telegram',
      purpose:
          'This download is for: $names. You need it once, then it works '
          'without internet. Every other language has its own download.',
      files: [
        ModelFile(
          name: tinyModelFile,
          url: '$_folder/$name.tzf.gz',
          bytes: int.parse(bytes),
          sha256: sha256,
        ),
        const ModelFile(
          name: tinyVoiceFile,
          url: '$_folder/silero_vad.onnx.gz',
          bytes: 1936861,
          sha256: '4f4fd094f7d05a852d037c5c190c91fd2c0b87047f4f788da63ad7322e7fbc13',
        ),
      ],
    );
  }
}
