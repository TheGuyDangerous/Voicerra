import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/recording/trim_sheet_state.dart';

Future<(Duration, Duration)?> showTrimSheet(
  BuildContext context,
  AudioPlayerController player,
) async {
  await player.pause();
  if (!context.mounted) return null;
  return showAppSheet<(Duration, Duration)>(context, TrimSheet(player: player));
}

class TrimSheet extends StatefulWidget {
  final AudioPlayerController player;

  const TrimSheet({super.key, required this.player});

  @override
  State<TrimSheet> createState() => TrimSheetState();
}
