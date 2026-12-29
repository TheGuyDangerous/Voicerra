import 'package:flutter/foundation.dart';

class TextActions {
  final VoidCallback onRead;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onSaveAsNote;
  final VoidCallback onDelete;
  final VoidCallback? onReadingLanguage;
  final VoidCallback onTranslate;

  const TextActions({
    required this.onRead,
    required this.onCopy,
    required this.onShare,
    required this.onSaveAsNote,
    required this.onDelete,
    required this.onReadingLanguage,
    required this.onTranslate,
  });
}
