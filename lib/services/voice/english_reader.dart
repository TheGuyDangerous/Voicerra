import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/sound_file.dart';
import 'package:voicerra/services/voice/voice_reader.dart';

class EnglishReader implements VoiceReader {
  final OfflineTts _model;

  EnglishReader(String folder)
    : _model = OfflineTts(
        OfflineTtsConfig(
          model: OfflineTtsModelConfig(
            pocket: OfflineTtsPocketModelConfig(
              lmFlow: '$folder/lm_flow.int8.onnx',
              lmMain: '$folder/lm_main.int8.onnx',
              encoder: '$folder/encoder.onnx',
              decoder: '$folder/decoder.int8.onnx',
              textConditioner: '$folder/text_conditioner.onnx',
              vocabJson: '$folder/vocab.json',
              tokenScoresJson: '$folder/token_scores.json',
              voiceEmbeddingCacheCapacity: 2,
            ),
            numThreads: 2,
          ),
        ),
      );

  @override
  Future<Sound> read(VoiceLine line) async {
    final sample = await readVoiceSample(line.voice.samplePath, seconds: 6);
    final audio = _model.generateWithConfig(
      text: line.text,
      config: OfflineTtsGenerationConfig(
        referenceAudio: sample.samples,
        referenceSampleRate: sample.rate,
        extra: const {'temperature': '0.7', 'seed': '7'},
      ),
    );
    return Sound(audio.samples, audio.sampleRate);
  }

  @override
  void close() => _model.free();
}
