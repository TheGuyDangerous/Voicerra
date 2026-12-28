import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/texts/calm/calm_text.dart';
import 'package:voicerra/widgets/texts/studio/studio_text.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';

class TextView extends StatelessWidget {
  final SavedText text;
  final List<SpeechPiece> pieces;
  final FileTranscriber? job;
  final TextTranslation? translation;
  final TextActions actions;

  const TextView({
    super.key,
    required this.text,
    required this.pieces,
    required this.job,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final name = SoundFile.nameOf(text.title);
    final title = name.isEmpty ? 'Transcript' : name;
    final button = HeaderButton(
      icon: Iconsax.export_1_copy,
      tooltip: 'Share text',
      onTap: actions.onShare,
    );

    return ByLook(
      calm: CalmText(
        title: title,
        button: button,
        text: text,
        pieces: pieces,
        job: job,
        translation: translation,
        actions: actions,
      ),
      studio: StudioText(
        title: title,
        button: button,
        text: text,
        pieces: pieces,
        job: job,
        translation: translation,
        actions: actions,
      ),
    );
  }
}
