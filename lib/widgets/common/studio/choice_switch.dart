import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/glass/glass_segments.dart';
import 'package:voicerra/widgets/common/studio/choice_segment.dart';

class ChoiceSwitch extends StatelessWidget {
  final List<String> choices;
  final String selected;
  final ValueChanged<String> onSelected;

  const ChoiceSwitch({
    super.key,
    required this.choices,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSegments(
      titles: choices,
      selected: choices.indexOf(selected),
      onChanged: (index) => onSelected(choices[index]),
      fallback: Container(
        height: 56,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            for (final choice in choices)
              Expanded(
                child: ChoiceSegment(
                  text: choice,
                  isSelected: choice == selected,
                  onTap: () => onSelected(choice),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
