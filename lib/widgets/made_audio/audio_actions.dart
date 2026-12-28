import 'package:flutter/foundation.dart';
import 'package:voicerra/models/audio_format.dart';

class AudioActions {
  final ValueChanged<AudioFormat> onFormat;
  final VoidCallback onShare;
  final VoidCallback onSave;
  final VoidCallback onTrim;
  final VoidCallback onDelete;

  const AudioActions({
    required this.onFormat,
    required this.onShare,
    required this.onSave,
    required this.onTrim,
    required this.onDelete,
  });
}
