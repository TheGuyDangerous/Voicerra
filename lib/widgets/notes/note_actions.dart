import 'package:flutter/foundation.dart';

class NoteActions {
  final VoidCallback onListen;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onStar;
  final VoidCallback onDelete;

  const NoteActions({
    required this.onListen,
    required this.onCopy,
    required this.onShare,
    required this.onStar,
    required this.onDelete,
  });
}
