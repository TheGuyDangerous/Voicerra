import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/texts/patient_writer.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class RecordingJob extends FileTranscriber {
  final bool keepsOldText;

  factory RecordingJob.of(
    Recording recording,
    TextLibrary library,
    SpeechEngine engine,
  ) {
    final id = recording.details.textId;
    return RecordingJob(
      recording,
      library,
      engine: engine,
      keepsOldText: library.texts.any((text) => text.id == id),
    );
  }

  RecordingJob(
    Recording recording,
    TextLibrary library, {
    required super.engine,
    required this.keepsOldText,
  }) : super(
         writer: (keepsOldText ? PatientWriter.new : TextWriter.new)(
           library,
           title: recording.title,
           id: recording.details.textId,
         ),
         sound: SoundFile(recording.file.path),
         language: recording.details.language,
       );

  @override
  bool get savesText => !keepsOldText || message.isEmpty;

  RecordingStep get nextStep => switch (message) {
    '' => RecordingStep.written,
    FileTranscriber.silent => RecordingStep.silent,
    FileTranscriber.stopped => RecordingStep.open,
    _ => RecordingStep.failed,
  };
}
