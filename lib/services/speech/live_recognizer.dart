import 'dart:typed_data';

import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/services/speech/language_tags.dart';
import 'package:voicerra/services/speech/speech_audio.dart';

class LiveRecognizer {
  static const double _tailSeconds = 0.7;

  final OnlineRecognizer _recognizer;
  final OnlineStream _stream;

  LiveRecognizer(this._recognizer, String language)
    : _stream = _recognizer.createStream() {
    if (language.isNotEmpty) {
      _stream.setOption(key: 'language', value: language);
    }
  }

  static OnlineRecognizer load(String folder) {
    return OnlineRecognizer(
      OnlineRecognizerConfig(
        model: OnlineModelConfig(
          transducer: OnlineTransducerModelConfig(
            encoder: '$folder/encoder.int8.onnx',
            decoder: '$folder/decoder.int8.onnx',
            joiner: '$folder/joiner.int8.onnx',
          ),
          tokens: readableTags('$folder/tokens.txt'),
          debug: false,
          numThreads: 2,
        ),
        rule3MinUtteranceLength: 60,
      ),
    );
  }

  String get text => _recognizer.getResult(_stream).text.trim();
  bool get isAtEnd => _recognizer.isEndpoint(_stream);

  void hear(Float32List samples) {
    _stream.acceptWaveform(samples: samples, sampleRate: speechRate);
    _decode();
  }

  void finish() {
    hear(Float32List((_tailSeconds * speechRate).round()));
    _stream.inputFinished();
    _decode();
  }

  void reset() => _recognizer.reset(_stream);

  void close() => _stream.free();

  void _decode() {
    while (_recognizer.isReady(_stream)) {
      _recognizer.decode(_stream);
    }
  }
}
