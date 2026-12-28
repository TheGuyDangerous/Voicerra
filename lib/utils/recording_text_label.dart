import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';

String recordingTextLabel(RecordingTexts texts, Recording recording) {
  if (texts.isWriting(recording)) {
    return 'Writing the text, ${texts.job!.percent}';
  }
  final step = texts.library.stepOf(recording);
  final hasText = texts.library.textOf(recording) != null;
  if (hasText && step != RecordingStep.written) {
    return 'Only a part of the text';
  }
  return switch (step) {
    RecordingStep.open => 'No text yet',
    RecordingStep.waiting => 'Its text comes next',
    RecordingStep.written => 'Text is ready',
    RecordingStep.silent => 'No words were found',
    RecordingStep.failed => 'The text could not be written',
  };
}
