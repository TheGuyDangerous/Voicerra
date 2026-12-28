import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/read_piece.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/services/voice/audio_tags.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/sound_writer.dart';
import 'package:voicerra/services/voice/voice_engine.dart';
import 'package:voicerra/utils/screen_awake.dart';
import 'package:voicerra/utils/voice/sentences.dart';

class AudioMaker with ChangeNotifier {
  final VoiceEngine engine;
  final MadeAudioStore store;
  double? progress;
  Object? _run;
  bool _isDisposed = false;

  AudioMaker(this.engine, {this.store = const MadeAudioStore()});

  bool get isMaking => progress != null;

  void stop() {
    _run = null;
    _show(null);
  }

  Future<MadeAudio?> make(
    VoiceOrder order,
    VoiceKind kind, {
    void Function(String path, Duration end)? onPart,
  }) async {
    final run = _run = Object();
    _show(0);
    final writer = SoundWriter(await store.newPath());
    try {
      final pieces = await _read(order, kind, writer, run, onPart);
      if (pieces.isEmpty) return null;
      return await _save(order, pieces, writer);
    } finally {
      if (!writer.isDone) await writer.discard();
      if (_run == run) stop();
    }
  }

  Future<List<ReadPiece>> _read(
    VoiceOrder order,
    VoiceKind kind,
    SoundWriter writer,
    Object run,
    void Function(String path, Duration end)? onPart,
  ) async {
    final pieces = <ReadPiece>[];
    final sentences = sentencesOf(order.text);
    for (final piece in sentences) {
      final sound = await engine.read(kind, order.lineOf(piece));
      if (_run == run) await writer.add(sound);
      if (_run != run) return [];
      pieces.add(ReadPiece(piece.end, writer.length));
      _show(piece.end / order.text.length);
      if (piece != sentences.last) onPart?.call(writer.path, writer.length);
    }
    return pieces;
  }

  Future<MadeAudio> _save(
    VoiceOrder order,
    List<ReadPiece> pieces,
    SoundWriter writer,
  ) async {
    final audio = MadeAudio(
      path: writer.path,
      title: order.title,
      text: order.text,
      voiceId: order.voice.id,
      voiceName: order.voice.name,
      madeAt: DateTime.now(),
      bytes: writer.bytes,
      pieces: pieces,
    );
    await writer.finish(audioTags(audio));
    await store.save(audio);
    return audio;
  }

  void _show(double? next) {
    if (_isDisposed) return;
    progress = next;
    keepScreenOn(this, isNeeded: next != null);
    notifyListeners();
  }

  @override
  void dispose() {
    stop();
    _isDisposed = true;
    super.dispose();
  }
}
