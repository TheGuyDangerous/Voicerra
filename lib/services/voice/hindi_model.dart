import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/services/voice/hindi_flow.dart';
import 'package:voicerra/services/voice/onnx/onnx.dart';
import 'package:voicerra/services/voice/onnx/onnx_session.dart';
import 'package:voicerra/services/voice/onnx/onnx_tensor.dart';
import 'package:voicerra/services/voice/onnx/stateful_session.dart';
import 'package:voicerra/services/voice/word_pieces.dart';

class HindiModel {
  static const int _width = 1024;

  final Onnx _onnx;
  final String _folder;
  late final WordPieces _words = WordPieces('$_folder/tokenizer.model');
  late final OnnxSession _text = _open('text_conditioner.onnx');
  late final HindiFlow flow = HindiFlow(_open('flow_lm_flow_int8.onnx'));
  late final StatefulSession _main = StatefulSession(
    _open('flow_lm_main_int8.onnx'),
    inputs: 2,
  );
  late final StatefulSession _decoder = StatefulSession(
    _open('mimi_decoder_int8.onnx'),
    inputs: 1,
  );

  HindiModel(this._folder, {required String library}) : _onnx = Onnx(library);

  void hearVoice(Float32List sample) {
    final encoder = _open('mimi_encoder.onnx');
    final audio = OnnxTensor.floats(_onnx, [1, 1, sample.length], sample);
    final voice = encoder.run([audio]).single;
    _main.clear();
    _tell([..._readStart(), ...voice.floats]);
    _main.keepStart();
    audio.close();
    voice.close();
    encoder.close();
  }

  void takeText(String text) {
    final ids = OnnxTensor.numbers(_onnx, _words.encode(text));
    final meaning = _text.run([ids]).single;
    _main.goToStart();
    _decoder.clear();
    _tell(meaning.floats);
    ids.close();
    meaning.close();
  }

  (Float32List, double) next(List<double> frame) => _runMain(frame, const []);

  List<double> soundOf(List<double> frames) {
    final shape = [
      1,
      frames.length ~/ HindiFlow.frameSize,
      HindiFlow.frameSize,
    ];
    final sound = _decoder.run([
      OnnxTensor.floats(_onnx, shape, frames),
    ]).single;
    final samples = Float32List.fromList(sound.floats);
    sound.close();
    return samples;
  }

  void close() {
    _text.close();
    flow.close();
    _main.close();
    _decoder.close();
    _onnx.close();
  }

  OnnxSession _open(String name) => OnnxSession(_onnx, '$_folder/$name');

  void _tell(List<double> words) => _runMain(const [], words);

  (Float32List, double) _runMain(List<double> frame, List<double> words) {
    final results = _main.run([
      OnnxTensor.floats(_onnx, [
        1,
        frame.length ~/ HindiFlow.frameSize,
        HindiFlow.frameSize,
      ], frame),
      OnnxTensor.floats(_onnx, [1, words.length ~/ _width, _width], words),
    ]);
    final [condition, ending] = results;
    final answer = (Float32List.fromList(condition.floats), ending.floats[0]);
    condition.close();
    ending.close();
    return answer;
  }

  Float32List _readStart() {
    final bytes = File('$_folder/bos_before_voice.npy').readAsBytesSync();
    return Float32List.sublistView(bytes.sublist(bytes.length - _width * 4));
  }
}
