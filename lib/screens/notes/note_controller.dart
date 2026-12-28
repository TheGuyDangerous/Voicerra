import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/note_writer.dart';
import 'package:voicerra/services/notes_library.dart';

class NoteController with ChangeNotifier {
  static const Duration _pause = Duration(seconds: 1);
  static const String unsaved = 'The note could not be saved.';

  final NotesLibrary library;
  final ListeningController listening;
  final ValueChanged<String> onFailed;
  final TextEditingController title;
  final TextEditingController words;
  Note note;
  Note _saved;
  Timer? _timer;
  String _before = '';
  bool _isClosing = false;
  bool _isDeleted = false;

  NoteController(
    this.note, {
    required this.library,
    required this.listening,
    required this.onFailed,
  }) : _saved = note,
       title = TextEditingController(text: note.title),
       words = TextEditingController(text: note.description) {
    title.addListener(_saveSoon);
    words.addListener(_saveSoon);
    listening.addListener(_takeWords);
    listening.onFailed = onFailed;
    listening.onFinished = (_) => _isClosing ? _finish() : save();
  }

  bool get isListening => listening.step != ListeningStep.off;

  Note get _written =>
      note.copy(title: title.text.trim(), description: words.text.trim());

  Future<void> startListening() async {
    await ListeningController.instance.stop();
    if (_written.isEmpty) note = note.copy(source: NoteSource.spoken);
    final text = words.text.trimRight();
    _before = text.isEmpty ? '' : '$text\n';
    await listening.start(NoteWriter());
  }

  Future<void> toggleImportant() {
    note = note.copy(isImportant: !note.isImportant);
    notifyListeners();
    return save();
  }

  Future<void> save() async {
    _timer?.cancel();
    final next = note = _written;
    if (_isDeleted || next.isEmpty) return;
    if (mapEquals(next.toJson(), _saved.toJson())) return;
    _saved = next;
    try {
      await library.save(next);
    } catch (_) {
      onFailed(unsaved);
    }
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
    if (note.isEmpty && !_saved.isEmpty) library.delete(note).ignore();
    listening.removeListener(_takeWords);
    title.dispose();
    words.dispose();
    dispose();
  }

  void _saveSoon() {
    _timer?.cancel();
    _timer = Timer(_pause, save);
  }

  void _takeWords() {
    final spoken = listening.writer?.transcript.words ?? '';
    if (spoken.isNotEmpty) words.text = '$_before$spoken';
    notifyListeners();
  }
}
