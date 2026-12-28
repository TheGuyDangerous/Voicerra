import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/utils/spoken_name.dart';
import 'package:voicerra/widgets/common/studio/choice_switch.dart';

class TextSwitch extends StatelessWidget {
  final SavedText text;
  final TextTranslation translation;

  const TextSwitch({super.key, required this.text, required this.translation});

  @override
  Widget build(BuildContext context) {
    final reading = translation.language!;
    final spoken = spokenName(text, reading: reading);

    return ChoiceSwitch(
      choices: [reading.name, spoken],
      selected: translation.isShown ? reading.name : spoken,
      onSelected: (word) => translation.show(isTranslated: word != spoken),
    );
  }
}
