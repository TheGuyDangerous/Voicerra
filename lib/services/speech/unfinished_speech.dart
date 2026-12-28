import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/models/unfinished_sentence.dart';
import 'package:voicerra/services/speech/sentence_store.dart';
import 'package:voicerra/services/speech/speech_audio.dart';

class UnfinishedSpeech {
  static const int _second = speechRate * 2;
  static const Duration _lead = Duration(seconds: 5);

  final int textId;
  final Duration offset;
  final SentenceStore store;
  final List<Uint8List> _sound = [];
  int _start = 0;
  int _heard = 0;
  int _kept = 0;
  int _decoded = 0;
  int _piecesBefore = 0;
  bool _isSpeaking = false;
  bool _hasSound = false;
  File? _file;
  Future<void> _work = Future.value();

  UnfinishedSpeech({
    required this.textId,
    required this.offset,
    this.store = const SentenceStore(),
  });

  bool get _isBehind => _heard - _decoded > _bytesIn(_lead);

  void hear(Uint8List audio) {
    _sound.add(audio);
    _heard += audio.length;
    if (!_isSpeaking && !_isBehind) return;
    if (_heard - _kept >= _second) _keep();
  }

  void follow(SpeechUpdate update, {required int piecesBefore}) {
    final isDone = update.pieces.isNotEmpty;
    _isSpeaking = update.text.isNotEmpty;
    _decoded = _bytesIn(update.position);
    _piecesBefore = piecesBefore;
    if (_isSpeaking && !isDone) return;
    _forget(before: isDone ? _decoded : _decoded - _bytesIn(_lead));
    if (_hasSound && (isDone || !_isBehind)) drop();
  }

  Future<void> drop() {
    _kept = _start;
    _hasSound = false;
    return _do(() async {
      final file = _file;
      _file = null;
      await file?.delete();
    });
  }

  int _bytesIn(Duration time) => time.inMilliseconds * _second ~/ 1000;

  void _forget({required int before}) {
    while (_sound.isNotEmpty && _start + _sound.first.length <= before) {
      _start += _sound.removeAt(0).length;
    }
    if (_kept < _start) _kept = _start;
  }

  void _keep() {
    final bytes = BytesBuilder();
    _sound.forEach(bytes.add);
    final sound = Uint8List.sublistView(bytes.takeBytes(), _kept - _start);
    final sentence = UnfinishedSentence(
      textId: textId,
      start: offset + Duration(milliseconds: _start * 1000 ~/ _second),
      piecesBefore: _piecesBefore,
    );
    _kept = _heard;
    _hasSound = true;
    _do(() async {
      final file = _file;
      if (file == null) {
        _file = await store.create(sentence, sound);
      } else {
        await file.writeAsBytes(sound, mode: FileMode.append);
      }
    });
  }

  Future<void> _do(Future<void> Function() change) =>
      _work = _work.then((_) => change()).catchError((_) {});
}
