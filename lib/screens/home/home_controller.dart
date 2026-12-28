import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:voicerra/utils/level_meter.dart';
import 'package:voicerra/utils/permissions.dart';

class HomeController with ChangeNotifier {
  final ValueChanged<String> onFailed;
  final VoidCallback onDenied;
  final SpeechToText _speech = SpeechToText();
  LevelMeter _meter = LevelMeter();
  bool _isListening = false;
  bool _isDisposed = false;
  String _text = '';

  HomeController({required this.onFailed, required this.onDenied});

  bool get isListening => _isListening;
  String get text => _text;
  List<double> get levels => _meter.levels;

  Future<void> start() async {
    try {
      final isAvailable = await _speech.initialize(
        onStatus: (status) {
          if (status == SpeechToText.doneStatus) _showListening(false);
        },
        onError: (_) => _fail(speechStopped),
      );
      if (_isDisposed) return;
      if (!isAvailable) return onDenied();
      _showListening(true);
      await _speech.listen(
        onResult: _showResult,
        onSoundLevelChange: _showLevel,
      );
    } catch (_) {
      _fail(speechMissing);
    }
  }

  Future<void> stop() async {
    if (!_isListening) return;
    _showListening(false);
    await _speech.stop();
  }

  void _fail(String message) {
    _showListening(false);
    if (!_isDisposed) onFailed(message);
  }

  void _showListening(bool isListening) {
    if (_isDisposed) return;
    _isListening = isListening;
    _meter = LevelMeter();
    notifyListeners();
  }

  void _showResult(SpeechRecognitionResult result) {
    if (_isDisposed) return;
    _text = result.recognizedWords;
    notifyListeners();
  }

  void _showLevel(double level) {
    if (_isDisposed) return;
    _meter.add(level);
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _speech.cancel();
    super.dispose();
  }
}
