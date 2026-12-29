import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/notes/note_fields.dart';
import 'package:voicerra/screens/notes/note_saver.dart';
import 'package:voicerra/services/note_writer.dart';
import 'package:voicerra/services/notes_library.dart';

class NoteController with ChangeNotifier {
  final NotesLibrary library;
  final ListeningController listening;
  final ValueChanged<String> onFailed;
  final ValueChanged<Note> onLost;
  late final NoteFields fields = NoteFields(note, onChanged: _saveSoon);
  Note note;
  final NoteSaver _saver;
  Timer? _timer;
  bool _isClosing = false;
  bool _isDeleted = false;

  NoteController(
    this.note, {
    required this.library,
    required this.listening,
    required this.onFailed,
    required this.onLost,
  }) : _saver = NoteSaver(library, note, onFailed: onFailed) {
    listening.addListener(_takeWords);
    listening.onFailed = onFailed;
    listening.onFinished = (_) => _isClosing ? _finish() : save();
  }

  bool get isListening => listening.step != ListeningStep.off;

  Future<void> startListening() async {
    await ListeningController.instance.stop();
    if (fields.writeInto(note).isEmpty) {
      note = note.copy(source: NoteSource.spoken);
    }
    fields.startSpeech();
    await listening.start(NoteWriter());
  }

  Future<void> toggleImportant() {
    note = note.copy(isImportant: !note.isImportant);
    notifyListeners();
    return save();
  }

  Future<void> save() async {
    _timer?.cancel();
    final next = note = fields.writeInto(note);
    if (_isDeleted || next.isEmpty) return;
    await _saver.save(next);
  }

  void leave() {
    listening.stop();
    save();
  }

  Future<void> delete() async {
    await save();
    _isDeleted = true;
    await library.delete(note);
  }

  Future<void> close() async {
    _isClosing = true;
    await listening.stop();
    if (!isListening) await _finish();
  }

  Future<void> _finish() async {
    await save();
    if (note.isEmpty && !_saver.isEmpty) library.delete(note).ignore();
    if (!_isDeleted && !note.isEmpty && !_saver.has(note)) onLost(note);
    listening.removeListener(_takeWords);
    fields.dispose();
    dispose();
  }

  void _saveSoon() {
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 1), save);
  }

  void _takeWords() {
    fields.showSpeech(listening.writer?.transcript.words ?? '');
    notifyListeners();
  }
}
