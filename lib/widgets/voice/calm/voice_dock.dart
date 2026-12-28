import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class VoiceDock extends StatelessWidget {
  static final List<double> _quiet = List.filled(60, 0);

  final VoiceWork? work;
  final VoiceActions actions;

  const VoiceDock({super.key, required this.work, required this.actions});

  @override
  Widget build(BuildContext context) {
    final work = this.work;
    if (work != null && work.isReading) {
      return SoundLine(
        icon: work.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
        tooltip: work.isPaused ? 'Play' : 'Pause',
        label: work.text,
        levels: _quiet,
        progress: work.progress,
        onTap: actions.onPause,
      );
    }

    return SoundLine(
      icon: work == null ? Iconsax.volume_high_copy : Icons.stop_rounded,
      tooltip: work == null ? 'Read it aloud' : 'Stop',
      label: work == null ? 'Tap to hear it' : work.text,
      levels: _quiet,
      progress: work?.progress ?? 0,
      onTap: work == null ? actions.onMake : actions.onStop,
    );
  }
}
