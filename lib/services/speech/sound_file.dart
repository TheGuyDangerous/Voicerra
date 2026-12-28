import 'dart:io';

import 'package:audio_decoder/audio_decoder.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/services/speech/recording_reader.dart';

class SoundFile {
  static const List<String> extensions = [
    ...['mp3', 'm4a', 'aac', 'wav', 'flac', 'ogg', 'opus'],
  ];

  final String path;
  final AudioCancelToken _cancelToken = AudioCancelToken();
  File? _copy;

  SoundFile(this.path);

  static String nameOf(String fileName) {
    final end = p.extension(fileName).toLowerCase().replaceFirst('.', '');
    final isSound = extensions.contains(end);
    return isSound ? p.basenameWithoutExtension(fileName) : fileName;
  }

  Future<String> open(void Function(double progress) onProgress) async {
    if (await _isReadable()) return path;
    final folder = await getTemporaryDirectory();
    final copy = _copy = File(p.join(folder.path, 'opened_sound.wav'));
    return AudioDecoder.convertToWav(
      path,
      copy.path,
      channels: 1,
      onProgress: onProgress,
      cancelToken: _cancelToken,
    );
  }

  void cancel() => _cancelToken.cancel();

  Future<void> close() async {
    final copy = _copy;
    if (copy != null && await copy.exists()) await copy.delete();
  }

  Future<bool> _isReadable() async {
    try {
      final reader = await RecordingReader.open(path);
      await reader.next();
      await reader.close();
      return true;
    } on FormatException {
      return false;
    }
  }
}
