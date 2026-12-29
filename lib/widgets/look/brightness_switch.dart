import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/word_switch.dart';
import 'package:voicerra/widgets/common/studio/choice_switch.dart';

class BrightnessSwitch extends StatelessWidget {
  static const Map<String, ThemeMode> _modes = {
    'Dark': ThemeMode.dark,
    'Light': ThemeMode.light,
    'Like the device': ThemeMode.system,
  };

  final LookController controller;

  const BrightnessSwitch({super.key, required this.controller});

  void _select(String word) => controller.setMode(_modes[word]!);

  @override
  Widget build(BuildContext context) {
    final words = _modes.keys.toList();
    final selected = words.firstWhere(
      (word) => _modes[word] == controller.mode,
    );

    return ByLook(
      calm: WordSwitch(words: words, selected: selected, onSelected: _select),
      studio: ChoiceSwitch(
        choices: words,
        selected: selected,
        onSelected: _select,
      ),
    );
  }
}
