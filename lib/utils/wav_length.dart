import 'package:voicerra/services/speech/recording_reader.dart';

Future<Duration> wavLength(String path) async {
  try {
    final reader = await RecordingReader.open(path);
    await reader.close();
    return reader.length;
  } catch (_) {
    return Duration.zero;
  }
}
