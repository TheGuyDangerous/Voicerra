import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/voice/calm/calm_voice_row.dart';
import 'package:voicerra/widgets/voice/hear_button.dart';
import 'package:voicerra/widgets/voice/studio/voice_tile.dart';

class VoiceRow extends StatelessWidget {
  final Voice voice;
  final bool isPicked;
  final bool isLoading;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onHear;
  final VoidCallback? onDelete;

  const VoiceRow({
    super.key,
    required this.voice,
    required this.isPicked,
    required this.isLoading,
    required this.isPlaying,
    required this.onTap,
    required this.onHear,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final buttons = [
      if (onDelete != null)
        IconButton(
          onPressed: onDelete,
          tooltip: 'Delete ${voice.name}',
          icon: const Icon(Iconsax.trash_copy, size: 22),
        ),
      HearButton(
        name: voice.name,
        isLoading: isLoading,
        isPlaying: isPlaying,
        onTap: onHear,
      ),
    ];

    return ByLook(
      calm: CalmVoiceRow(
        voice: voice,
        isPicked: isPicked,
        buttons: buttons,
        onTap: onTap,
      ),
      studio: VoiceTile(
        voice: voice,
        isPicked: isPicked,
        buttons: buttons,
        onTap: onTap,
      ),
    );
  }
}
