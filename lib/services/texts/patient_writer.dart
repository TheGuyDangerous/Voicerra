import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class PatientWriter extends TextWriter {
  PatientWriter(super.library, {super.title, super.id});

  @override
  void add(SpeechUpdate update, {Duration offset = Duration.zero}) =>
      transcript.add(update, offset: offset);
}
