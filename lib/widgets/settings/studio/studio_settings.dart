import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/settings/about_links.dart';
import 'package:voicerra/widgets/settings/brightness_button.dart';
import 'package:voicerra/widgets/settings/cloud_key_tile.dart';
import 'package:voicerra/widgets/settings/studio/about_list.dart';
import 'package:voicerra/widgets/settings/studio/look_stage.dart';

class StudioSettings extends StatelessWidget {
  final String version;
  final VoidCallback onLook;
  final VoidCallback onContributors;
  final VoidCallback onLicences;

  const StudioSettings({
    super.key,
    required this.version,
    required this.onLook,
    required this.onContributors,
    required this.onLicences,
  });

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Settings',
      button: const BrightnessButton(),
      children: [
        LookStage(onTap: onLook),
        TwinRow(
          left: DeskCard(
            leading: const IconDisc(icon: Iconsax.people_copy),
            title: 'Contributors',
            subtitle: 'Who made it',
            onTap: onContributors,
          ),
          right: DeskCard(
            leading: const IconDisc(icon: Iconsax.message_question_copy),
            title: 'Report a bug',
            subtitle: 'On GitHub',
            onTap: () => openLink(context, bugUrl),
          ),
        ),
        const CloudKeyTile(),
        AboutList(version: version, onLicences: onLicences),
      ],
    );
  }
}
