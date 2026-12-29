import 'package:flutter/foundation.dart';

class RecordingActions {
  final VoidCallback onWriteText;
  final VoidCallback onWriteAgain;
  final VoidCallback onReadingLanguage;
  final VoidCallback onTranslate;
  final VoidCallback onShare;
  final VoidCallback onRead;
  final VoidCallback onCopy;
  final VoidCallback onSaveAsNote;
  final VoidCallback onRename;
  final VoidCallback onTrim;
  final VoidCallback onDelete;

  const RecordingActions({
    required this.onWriteText,
    required this.onWriteAgain,
    required this.onReadingLanguage,
    required this.onTranslate,
    required this.onShare,
    required this.onRead,
    required this.onCopy,
    required this.onSaveAsNote,
    required this.onRename,
    required this.onTrim,
    required this.onDelete,
  });
}
