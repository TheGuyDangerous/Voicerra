import 'package:http/http.dart' show ClientException;
import 'package:voicerra/models/wav_header.dart';

String transcriptionError(Object error) {
  if (error is ClientException) {
    return 'Transcription failed. ${error.message}';
  }
  if (error == WavHeader.notWav) {
    return 'Transcription failed. Only WAV files can be read.';
  }
  return 'Transcription failed. Check that the key has not been revoked.';
}
