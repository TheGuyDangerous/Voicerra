import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/home/studio/script_discs.dart';

class LanguageCard extends StatelessWidget {
  final SpokenLanguage language;
  final VoidCallback onTap;

  const LanguageCard({super.key, required this.language, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return StudioCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 12,
        children: [
          const ScriptDiscs(),
          LabelLine(label: 'You speak', name: language.name),
        ],
      ),
    );
  }
}
