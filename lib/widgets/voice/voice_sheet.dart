import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/voice/voice_choice.dart';
import 'package:voicerra/services/voice/voice_engine.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/voice/voice_sheet_state.dart';

Future<void> showVoiceSheet(
  BuildContext context, {
  required VoiceChoice choice,
  required VoiceEngine engine,
  required ModelDownloads? downloads,
  required VoidCallback onOwnVoice,
}) => showAppSheet<void>(
  context,
  VoiceSheet(
    choice: choice,
    engine: engine,
    downloads: downloads,
    onOwnVoice: onOwnVoice,
  ),
);

class VoiceSheet extends StatefulWidget {
  final VoiceChoice choice;
  final VoiceEngine engine;
  final ModelDownloads? downloads;
  final VoidCallback onOwnVoice;

  const VoiceSheet({
    super.key,
    required this.choice,
    required this.engine,
    required this.downloads,
    required this.onOwnVoice,
  });

  @override
  State<VoiceSheet> createState() => VoiceSheetState();
}
