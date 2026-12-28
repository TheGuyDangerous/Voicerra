import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/texts/calm/text_row.dart';
import 'package:voicerra/widgets/texts/studio/recent_card.dart';

Future<void> openAllTexts(
  BuildContext context,
  LiveTranslation live,
  VoidCallback onOpenFile,
) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => AllTextsScreen(live: live, onOpenFile: onOpenFile),
    ),
  );
}

class AllTextsScreen extends StatelessWidget {
  final LiveTranslation live;
  final VoidCallback onOpenFile;

  const AllTextsScreen({
    super.key,
    required this.live,
    required this.onOpenFile,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: live.library,
      builder: (context, _) => PageFrame(
        title: 'Your texts',
        button: HeaderButton(
          icon: Iconsax.document_upload_copy,
          tooltip: 'Open an audio file',
          onTap: onOpenFile,
        ),
        children: [
          for (final text in live.library.texts)
            ByLook(
              calm: TextRow(
                text: text,
                onTap: () => openText(context, text, live),
              ),
              studio: RecentCard(
                text: text,
                onTap: () => openText(context, text, live),
              ),
            ),
        ],
      ),
    );
  }
}
