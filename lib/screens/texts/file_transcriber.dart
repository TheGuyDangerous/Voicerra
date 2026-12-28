import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/texts/text_writer.dart';
import 'package:voicerra/utils/screen_awake.dart';

class FileTranscriber with ChangeNotifier {
  static const String unreadable =
      'This file could not be read. MP3, M4A and WAV files work best.';
  static const String failed =
      'The text could not be written. Please try again.';
  static const String silent = 'No words were found in it.';
  static const String stopped = 'Stopped before the end.';

  final SpeechEngine engine;
  final TextWriter writer;
  final SoundFile sound;
  final bool keepsScreenOn;
  final String? language;
  SpeechSession? _session;
  bool _isStopped = false;
  double? progress = 0;
  String step = 'Opening the file';
  String message = '';

  FileTranscriber({
    required this.engine,
    required this.writer,
    required this.sound,
    this.keepsScreenOn = true,
    this.language,
  });

  bool get isRunning => progress != null;
  String get percent => '${((progress ?? 1) * 100).clamp(0, 100).round()}%';

  Future<void> run() async {
    keepScreenOn(this, isNeeded: keepsScreenOn);
    try {
      final path = await sound.open(_showProgress);
      if (!_isStopped) await _write(path);
      if (writer.transcript.isEmpty) message = silent;
    } catch (_) {
      message = _session == null ? unreadable : failed;
    }
    if (_isStopped) message = stopped;
    await _finish();
  }

  void stop() {
    _isStopped = true;
    sound.cancel();
    _session?.cancel();
  }

  Future<void> _write(String path) async {
    step = 'Writing the text';
    _showProgress(0);
    final code = language ?? (await SpeechSettings.instance.load()).code;
    final session = engine.transcribe(path, language: code);
    _session = session;
    if (_isStopped) session.cancel();
    await for (final update in session.updates) {
      writer.add(update);
      final length = session.total.inMilliseconds;
      _showProgress(length == 0 ? 0 : update.position.inMilliseconds / length);
    }
  }

  Future<void> _finish() async {
    try {
      await writer.finish();
      await sound.close();
    } catch (_) {
      message = 'The text could not be saved.';
    }
    keepScreenOn(this, isNeeded: false);
    _showProgress(null);
  }

  void _showProgress(double? next) {
    progress = next;
    notifyListeners();
  }
}
