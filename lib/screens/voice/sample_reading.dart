import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/services/speech/resampler.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/utils/voice/loudness.dart';
import 'package:voicerra/utils/voice/said_words.dart';
import 'package:voicerra/utils/voice/sample_quality.dart';

class SampleReading {
  static const int rate = 24000;
  static const Duration longest = Duration(seconds: 30);
  static const Duration _shortest = Duration(seconds: 6);

  final String sentence;
  final SpeechSession session;
  final SampleQuality quality = SampleQuality(rate);
  final Resampler _resampler = Resampler(rate);
  final Transcript _heard = Transcript();
  final BytesBuilder _audio = BytesBuilder();
  late SaidWords said = SaidWords.of(sentence, '');

  StreamSubscription<SpeechUpdate>? _updates;

  SampleReading(this.sentence, this.session);

  void follow({
    required VoidCallback onChanged,
    required VoidCallback onFailed,
    required VoidCallback onDone,
  }) {
    _updates = session.updates.listen(
      (update) {
        _write(update);
        onChanged();
      },
      onError: (_) => onFailed(),
      onDone: onDone,
    );
  }

  void cancel() {
    _updates?.cancel();
    session.cancel();
  }

  void hear(Uint8List audio) {
    final samples = samplesOf(audio);
    _audio.add(audio);
    quality.hear(samples);
    session.hear(pcmOf(_resampler.convert(samples)));
  }

  void _write(SpeechUpdate update) {
    _heard.add(update);
    said = SaidWords.of(sentence, _heard.words);
  }

  int get lettersRead {
    final words = RegExp(r'\S+').allMatches(sentence).take(said.reached);
    return words.isEmpty ? 0 : words.last.end;
  }

  Sound get sample {
    final samples = quality.withoutSilence(samplesOf(_audio.toBytes()));
    return Sound(evenLoudness(samples), rate);
  }

  String? get problem {
    if (!quality.isLoud) return 'That was too quiet. Hold the device closer.';
    if (!quality.isQuietRoom) return 'There is too much noise around you.';
    if (!said.isEnough) {
      return 'Voicerra did not hear the whole text. Please read every word.';
    }
    if (sample.length < _shortest) return 'That was very fast. Read it slowly.';
    return null;
  }
}
