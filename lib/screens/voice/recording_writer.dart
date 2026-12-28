import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/screen_awake.dart';

class RecordingWriter with ChangeNotifier {
  final SpeechEngine engine;
  Transcript _transcript = Transcript();
  SpeechSession? _session;
  String _message = '';
  double? progress;
  bool isStopped = false;

  RecordingWriter(this.engine);

  String get message => _message;
  String get words => _transcript.words;

  Future<void> start(File recording) async {
    if (progress != null) return;
    _transcript = Transcript();
    isStopped = false;
    _message = '';
    _showProgress(0);
    final language = await SpeechSettings.instance.load();
    final session = engine.transcribe(recording.path, language: language.code);
    _session = session;
    try {
      await for (final update in session.updates) {
        _add(update, session.total);
      }
      if (_transcript.isEmpty) _message = 'No speech was found in that file.';
    } catch (_) {
      _message = 'Transcription failed. Please try again.';
    }
    if (_session != session) return;
    _session = null;
    _showProgress(null);
  }

  void stop() {
    isStopped = true;
    _message = 'Stopped before the end.';
    _session?.cancel();
  }

  void _add(SpeechUpdate update, Duration total) {
    if (_session == null) return;
    _transcript.add(update);
    final length = total.inMilliseconds;
    _showProgress(length == 0 ? 0 : update.position.inMilliseconds / length);
  }

  void _showProgress(double? next) {
    progress = next;
    keepScreenOn(this, isNeeded: next != null);
    notifyListeners();
  }

  @override
  void dispose() {
    _session?.cancel();
    _session = null;
    keepScreenOn(this, isNeeded: false);
    super.dispose();
  }
}
