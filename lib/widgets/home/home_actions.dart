import 'package:flutter/foundation.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';

class HomeActions {
  final VoidCallback onListen;
  final VoidCallback onLanguage;
  final VoidCallback onOpenFile;
  final VoidCallback? onReadingLanguage;
  final VoidCallback onReadAloud;
  final VoidCallback onAllTexts;
  final VoidCallback onSearch;
  final RowActions row;
  final ValueChanged<FileTranscriber> onJob;

  const HomeActions({
    required this.onListen,
    required this.onLanguage,
    required this.onOpenFile,
    required this.onReadingLanguage,
    required this.onReadAloud,
    required this.onAllTexts,
    required this.onSearch,
    required this.row,
    required this.onJob,
  });
}
