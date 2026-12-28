import 'package:flutter/foundation.dart';

class TextActions {
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onSaveAsNote;
  final VoidCallback onDelete;

  const TextActions({
    required this.onCopy,
    required this.onShare,
    required this.onSaveAsNote,
    required this.onDelete,
  });
}
