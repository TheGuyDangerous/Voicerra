import 'package:http/http.dart' show ClientException;

String transcriptionError(Object error) {
  if (error is ClientException) {
    return 'Transcription failed. ${error.message}';
  }
  if (error is FormatException) {
    return 'Transcription failed. Only WAV files can be read.';
  }
  return 'Transcription failed. Check that the key has not been revoked.';
}
