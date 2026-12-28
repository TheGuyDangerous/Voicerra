import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/settings/brightness_button.dart';
import 'package:voicerra/widgets/settings/calm/calm_about.dart';
import 'package:voicerra/widgets/settings/cloud_key_tile.dart';
import 'package:voicerra/widgets/settings/look_name.dart';

class CalmSettings extends StatelessWidget {
  final String version;
  final VoidCallback onLook;
  final VoidCallback onContributors;
  final VoidCallback onLicences;

  const CalmSettings({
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
        const SentenceLine(text: 'Look'),
        SentenceLine(text: LookScope.of(context).look.label, onTap: onLook),
        SentenceLine(text: lookName(context), onTap: onLook),
        const SizedBox(height: 16),
        const CloudKeyTile(),
        CalmAbout(
          version: version,
          onContributors: onContributors,
          onLicences: onLicences,
        ),
      ],
    );
  }
}
