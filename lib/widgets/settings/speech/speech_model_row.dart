import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';

class SpeechModelRow extends StatelessWidget {
  static const String entry = 'speech model';
  static const String _title = 'Speech model';

  final VoidCallback onTap;

  const SpeechModelRow({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (!canUseTinyAsr) return const SizedBox.shrink();
    final name = SpeechSettings.instance.choice.label;

    return ChosenRow(
      entry: entry,
      child: ByLook(
        calm: CalmRow(
          icon: Iconsax.cpu_copy,
          title: _title,
          subtitle: name,
          onTap: onTap,
        ),
        studio: LineCard(
          leading: const IconDisc(icon: Iconsax.cpu_copy),
          title: _title,
          subtitle: name,
          onTap: onTap,
        ),
      ),
    );
  }
}
