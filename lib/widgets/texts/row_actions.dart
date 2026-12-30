import 'package:flutter/foundation.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';

class RowActions {
  final ValueChanged<SavedText> onOpen;
  final ValueChanged<SavedText> onMore;
  final ValueChanged<SavedText> onRead;
  final ValueChanged<SavedText> onShare;
  final ValueChanged<SavedText> onSaveAsNote;
  final ValueChanged<SavedText> onDelete;
  final void Function(SavedText text, TextPlace place) onMove;

  const RowActions({
    required this.onOpen,
    required this.onMore,
    required this.onRead,
    required this.onShare,
    required this.onSaveAsNote,
    required this.onDelete,
    required this.onMove,
  });
}
