import 'package:flutter/foundation.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';

class HomeActions {
  final VoidCallback onListen;
  final VoidCallback onLanguage;
  final VoidCallback onOpenFile;
  final VoidCallback? onReadingLanguage;
  final VoidCallback onReadAloud;
  final VoidCallback onAllTexts;
  final ValueChanged<SavedText> onText;
  final ValueChanged<FileTranscriber> onJob;

  const HomeActions({
    required this.onListen,
    required this.onLanguage,
    required this.onOpenFile,
    required this.onReadingLanguage,
    required this.onReadAloud,
    required this.onAllTexts,
    required this.onText,
    required this.onJob,
  });
}
