import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/read_piece.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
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
  bool _isStopped = false;
  bool _isDisposed = false;

  AudioMaker(this.engine, {this.store = const MadeAudioStore()});

  bool get isMaking => progress != null;

  void stop() => _isStopped = true;

  Future<MadeAudio?> make(VoiceOrder order, VoiceKind kind) async {
    _isStopped = false;
    _show(0);
    final writer = SoundWriter(await store.newPath());
    try {
      final pieces = await _read(order, kind, writer);
      if (pieces.isEmpty) return null;
      return await _save(order, pieces, writer);
    } finally {
      if (!writer.isDone) await writer.discard();
      _show(null);
    }
  }

  Future<List<ReadPiece>> _read(
    VoiceOrder order,
    VoiceKind kind,
    SoundWriter writer,
  ) async {
    final pieces = <ReadPiece>[];
    for (final piece in sentencesOf(order.text)) {
      final line = VoiceLine(
        text: order.text.substring(piece.start, piece.end).trim(),
        language: order.language,
        voice: order.voice,
      );
      final sound = await engine.read(kind, line);
      if (_isStopped) return [];
      await writer.add(sound);
      pieces.add(ReadPiece(piece.end, writer.length));
      _show(piece.end / order.text.length);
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
    keepScreenOn(this, isNeeded: false);
    _isDisposed = true;
    super.dispose();
  }
}
