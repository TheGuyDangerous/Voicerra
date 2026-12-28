import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/recording/trim_sheet_state.dart';

class TrimSheet extends StatefulWidget {
  final AudioPlayerController player;

  const TrimSheet({super.key, required this.player});

  @override
  State<TrimSheet> createState() => TrimSheetState();
}
