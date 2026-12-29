import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/voice/made_row.dart';

class MadeSheet extends StatelessWidget {
  final List<MadeAudio> made;

  const MadeSheet({super.key, required this.made});

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Made audio',
      subtitle: made.isEmpty
          ? 'Nothing yet. Write a text and let a voice read it.'
          : 'All of it is on this device.',
      children: [
        for (final audio in made)
          Padding(
            padding: EdgeInsets.only(bottom: LookScope.of(context).look.gap),
            child: MadeRow(
              audio: audio,
              isOnSheet: true,
              onTap: () => Navigator.pop(context, audio),
            ),
          ),
      ],
    );
  }
}
