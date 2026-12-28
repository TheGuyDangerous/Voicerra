import 'package:flutter/foundation.dart';
import 'package:voicerra/models/recording.dart';

class RecorderActions {
  final VoidCallback onRecord;
  final VoidCallback onPause;
  final VoidCallback onMark;
  final VoidCallback onSave;
  final VoidCallback onDiscard;
  final ValueChanged<Recording> onOpen;

  const RecorderActions({
    required this.onRecord,
    required this.onPause,
    required this.onMark,
    required this.onSave,
    required this.onDiscard,
    required this.onOpen,
  });
}
