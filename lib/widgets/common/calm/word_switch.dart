import 'package:material_ui/material_ui.dart';

class WordSwitch extends StatelessWidget {
  final List<String> words;
  final String selected;
  final ValueChanged<String> onSelected;

  const WordSwitch({
    super.key,
    required this.words,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Wrap(
      spacing: 24,
      children: [
        for (final word in words)
          Semantics(
            button: true,
            selected: word == selected,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onSelected(word),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  word,
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: word == selected ? colors.primary : colors.outline,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
