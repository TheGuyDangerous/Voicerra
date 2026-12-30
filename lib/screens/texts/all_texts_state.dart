import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/screens/texts/all_texts_screen.dart';
import 'package:voicerra/screens/texts/archive_screen.dart';
import 'package:voicerra/screens/texts/text_finder.dart';
import 'package:voicerra/screens/texts/use_row.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/texts/archive_row.dart';
import 'package:voicerra/widgets/texts/text_list.dart';

class AllTextsState extends State<AllTextsScreen> {
  late final TextFinder _finder = TextFinder(widget.live.library);

  @override
  void dispose() {
    _finder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_finder, widget.live.library]),
      builder: (context, _) {
        final archived = widget.live.library.inPlace(TextPlace.archived);
        final isSearching = _finder.isSearching;

        return TextList(
          title: 'Your texts',
          button: HeaderButton(
            icon: Iconsax.document_upload_copy,
            tooltip: 'Open an audio file',
            onTap: () => widget.onOpenFile(context),
          ),
          search: SearchField(
            hint: 'Search in your texts',
            controller: _finder.field,
            isOpen: widget.isSearch,
            onChanged: (_) => _finder.refresh(),
          ),
          texts: _finder.texts,
          actions: rowActions(context, widget.live),
          end: isSearching
              ? (_finder.texts.isEmpty
                    ? const NothingFound(text: 'No text has these words.')
                    : null)
              : (archived.isEmpty
                    ? null
                    : ArchiveRow(
                        count: archived.length,
                        onTap: () => openArchive(context, widget.live),
                      )),
        );
      },
    );
  }
}
