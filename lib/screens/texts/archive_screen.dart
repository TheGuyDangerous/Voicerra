import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/screens/texts/use_row.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';
import 'package:voicerra/widgets/texts/text_list.dart';

Future<void> openArchive(BuildContext context, LiveTranslation live) {
  return Navigator.of(context)
      .push(ListRoute(builder: (_) => ArchiveScreen(live: live)));
}

class ArchiveScreen extends StatelessWidget {
  final LiveTranslation live;

  const ArchiveScreen({super.key, required this.live});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: live.library,
      builder: (context, _) {
        final texts = live.library.inPlace(TextPlace.archived);

        return TextList(
          title: 'Archive',
          button: const SizedBox.shrink(),
          texts: texts,
          actions: rowActions(context, live),
          end: texts.isEmpty
              ? const NothingFound(text: 'Nothing is in the archive.')
              : null,
        );
      },
    );
  }
}
