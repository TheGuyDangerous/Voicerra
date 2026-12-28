import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/voice_reader.dart';

class ReadyReader implements VoiceReader {
  static const int _steps = 8;

  final OfflineTts _model;

  ReadyReader(String folder)
    : _model = OfflineTts(
        OfflineTtsConfig(
          model: OfflineTtsModelConfig(
            supertonic: OfflineTtsSupertonicModelConfig(
              durationPredictor: '$folder/duration_predictor.int8.onnx',
              textEncoder: '$folder/text_encoder.int8.onnx',
              vectorEstimator: '$folder/vector_estimator.int8.onnx',
              vocoder: '$folder/vocoder.int8.onnx',
              ttsJson: '$folder/tts.json',
              unicodeIndexer: '$folder/unicode_indexer.bin',
              voiceStyle: '$folder/voice.bin',
            ),
            numThreads: 4,
          ),
        ),
      );

  @override
  Future<Sound> read(VoiceLine line) async {
    final audio = _model.generateWithConfig(
      text: line.text,
      config: OfflineTtsGenerationConfig(
        sid: line.voice.speaker,
        numSteps: _steps,
        extra: {'lang': line.language},
      ),
    );
    return Sound(audio.samples, audio.sampleRate);
  }

  @override
  void close() => _model.free();
}
