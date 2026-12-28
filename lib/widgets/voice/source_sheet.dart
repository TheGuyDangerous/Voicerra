import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class SourceSheet extends StatelessWidget {
  static const int _previewLength = 80;

  final List<SourceText> sources;

  const SourceSheet({super.key, required this.sources});

  String _preview(SourceText source) {
    final text = source.text.replaceAll('\n', ' ').trim();
    if (text.length <= _previewLength) return text;
    return '${text.substring(0, _previewLength).trimRight()} ...';
  }

  String _subtitle(bool isLocked) {
    if (isLocked) return 'Your notes are locked. Unlock them in Notes.';
    if (sources.isEmpty) return 'There is no note and no transcript yet.';
    return 'From Home or from your notes.';
  }

  @override
  Widget build(BuildContext context) {
    final lock = NotesLock.instance;

    return ListenableBuilder(
      listenable: lock,
      builder: (context, _) => AppSheet(
        title: 'Take a text',
        subtitle: _subtitle(lock.isLocked),
        children: [
          for (final source in sources)
            if (!source.isNote || !lock.isHidden)
              Padding(
                padding: EdgeInsets.only(
                  bottom: LookScope.of(context).look.gap,
                ),
                child: ItemRow(
                  icon: Iconsax.note_copy,
                  title: source.title,
                  subtitle: _preview(source),
                  isOnSheet: true,
                  onTap: () => Navigator.pop(context, source),
                ),
              ),
        ],
      ),
    );
  }
}
