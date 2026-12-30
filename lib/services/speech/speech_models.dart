import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/live_recognizer.dart';
import 'package:voicerra/services/speech/sound_decoder.dart';
import 'package:voicerra/services/speech/speech_decoder.dart';
import 'package:voicerra/services/speech/tiny/tiny_decoder.dart';
import 'package:voicerra/services/speech/tiny/tiny_file.dart';
import 'package:voicerra/services/speech/tiny/tiny_model.dart';
import 'package:voicerra/services/speech/tiny/tiny_talk.dart';
import 'package:voicerra/services/speech/voice_detector.dart';

class SpeechModels {
  final String folder;
  final String? library;
  final Map<String, TinyModel> _tiny = {};
  OnlineRecognizer? _nemotron;

  SpeechModels(this.folder, this.library);

  SoundDecoder open(SpeechCommand command) {
    return switch (command.choice) {
      SpeechChoice.nemotron => _openNemotron(command.language),
      SpeechChoice.tiny => _openTiny(command),
    };
  }

  void closeOthers(SpeechCommand command) {
    final isTiny = command.choice == SpeechChoice.tiny;
    if (isTiny) _closeNemotron();
    _closeTiny(except: isTiny ? tinyPackOf(command.language).model.id : '');
  }

  void close() {
    _closeNemotron();
    _closeTiny();
  }

  void _closeNemotron() {
    _nemotron?.free();
    _nemotron = null;
  }

  void _closeTiny({String except = ''}) {
    for (final id in _tiny.keys.toList()) {
      if (id != except) _tiny.remove(id)!.close();
    }
  }

  SoundDecoder _openNemotron(String language) {
    final path = '$folder/${speechModel.id}';
    final model = _nemotron ??= _loadNemotron(path);
    return SpeechDecoder(
      recognizer: LiveRecognizer(model, language),
      detector: VoiceDetector(path),
      language: language,
    );
  }

  OnlineRecognizer _loadNemotron(String path) {
    initBindings(library);
    return LiveRecognizer.load(path);
  }

  SoundDecoder _openTiny(SpeechCommand command) {
    final pack = tinyPackOf(command.language);
    final id = pack.model.id;
    final model = _tiny[id] ??= TinyModel.load('$folder/$id');
    final code = pack.codes[command.language]!;
    final isFile = command.action == SpeechAction.readFile;
    final stream = isFile ? TinyFile(model, code) : TinyTalk(model, code);
    return TinyDecoder(stream, command.language);
  }
}
