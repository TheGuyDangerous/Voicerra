import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';

class VoiceActions {
  final VoidCallback onMake;
  final VoidCallback onStop;
  final VoidCallback onPause;
  final VoidCallback onVoice;
  final VoidCallback onLanguage;
  final VoidCallback onPaste;
  final VoidCallback onTakeText;
  final VoidCallback onSwap;
  final VoidCallback onOwnVoice;
  final VoidCallback onAllMade;
  final ValueChanged<MadeAudio> onOpen;

  const VoiceActions({
    required this.onMake,
    required this.onStop,
    required this.onPause,
    required this.onVoice,
    required this.onLanguage,
    required this.onPaste,
    required this.onTakeText,
    required this.onSwap,
    required this.onOwnVoice,
    required this.onAllMade,
    required this.onOpen,
  });
}
