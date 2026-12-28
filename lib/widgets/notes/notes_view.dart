import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/notes/calm/calm_no_notes.dart';
import 'package:voicerra/widgets/notes/calm/calm_notes.dart';
import 'package:voicerra/widgets/notes/studio/studio_no_notes.dart';
import 'package:voicerra/widgets/notes/studio/studio_notes.dart';

class NotesView extends StatelessWidget {
  final List<Note>? notes;
  final String words;
  final ValueChanged<String> onSearch;
  final VoidCallback onWrite;
  final VoidCallback onSpeak;
  final ValueChanged<Note> onOpen;

  const NotesView({
    super.key,
    required this.notes,
    required this.words,
    required this.onSearch,
    required this.onWrite,
    required this.onSpeak,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final all = notes;
    final button = HeaderButton(
      icon: Iconsax.add_copy,
      tooltip: 'New note',
      onTap: onWrite,
    );

    final found = (all ?? []).where((note) => note.contains(words)).toList();
    final isEmpty = all == null || all.isEmpty;

    return SplitPage(
      hint: EntryHint(
        icon: Iconsax.note_copy,
        text: isEmpty
            ? 'Your notes open here.'
            : 'Choose a note to open it here.',
      ),
      list: isEmpty
          ? PageFrame(
              title: 'Notes',
              button: button,
              children: [
                if (all != null)
                  ByLook(
                    calm: CalmNoNotes(onWrite: onWrite, onSpeak: onSpeak),
                    studio: StudioNoNotes(onWrite: onWrite, onSpeak: onSpeak),
                  ),
              ],
            )
          : ByLook(
              calm: CalmNotes(
                button: button,
                notes: found,
                onSearch: onSearch,
                onOpen: onOpen,
              ),
              studio: StudioNotes(
                button: button,
                notes: found,
                onSearch: onSearch,
                onOpen: onOpen,
              ),
            ),
    );
  }
}
