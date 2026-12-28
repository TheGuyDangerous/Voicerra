import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/texts/calm/text_row.dart';
import 'package:voicerra/widgets/texts/studio/recent_card.dart';

Future<void> openAllTexts(
  BuildContext context,
  TextLibrary library,
  ValueChanged<BuildContext> onOpenFile,
) {
  return Navigator.of(context).push(
    ListRoute(
      builder: (_) => AllTextsScreen(library: library, onOpenFile: onOpenFile),
    ),
  );
}

class AllTextsScreen extends StatelessWidget {
  final TextLibrary library;
  final ValueChanged<BuildContext> onOpenFile;

  const AllTextsScreen({
    super.key,
    required this.library,
    required this.onOpenFile,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: library,
      builder: (context, _) => SplitPage(
        hint: const EntryHint(
          icon: Iconsax.document_text_copy,
          text: 'Choose a text to open it here.',
        ),
        list: PageFrame(
          title: 'Your texts',
          button: HeaderButton(
            icon: Iconsax.document_upload_copy,
            tooltip: 'Open an audio file',
            onTap: () => onOpenFile(context),
          ),
          children: [
            for (final text in library.texts)
              ChosenRow(
                entry: text.id,
                child: ByLook(
                  calm: TextRow(
                    text: text,
                    onTap: () => openText(context, text, library: library),
                  ),
                  studio: RecentCard(
                    text: text,
                    onTap: () => openText(context, text, library: library),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
