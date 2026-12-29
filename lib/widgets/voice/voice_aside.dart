import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/widgets/common/split/aside_page.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/voice/made_shelf.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class VoiceAside extends StatelessWidget {
  final Widget page;
  final List<MadeAudio> made;
  final VoiceActions actions;

  const VoiceAside({
    super.key,
    required this.page,
    required this.made,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AsidePage(
      page: page,
      hint: made.isEmpty
          ? const EntryHint(
              icon: Iconsax.music_library_2_copy,
              text: 'The audio you make is kept here.',
            )
          : null,
      aside: MadeShelf(made: made, actions: actions),
    );
  }
}
