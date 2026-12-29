import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class RecordingJob extends FileTranscriber {
  RecordingJob(
    Recording recording,
    TextLibrary library, {
    required super.engine,
  }) : super(
         writer: TextWriter(
           library,
           title: recording.title,
           id: recording.details.textId,
         ),
         sound: SoundFile(recording.file.path),
         keepsScreenOn: false,
         language: recording.details.language,
       );

  RecordingStep get nextStep => switch (message) {
    '' => RecordingStep.written,
    FileTranscriber.silent => RecordingStep.silent,
    FileTranscriber.stopped => RecordingStep.open,
    _ => RecordingStep.failed,
  };
}
