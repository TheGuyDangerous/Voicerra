import 'package:material_ui/material_ui.dart';

class ScriptDiscs extends StatelessWidget {
  static const List<String> _letters = ['अ', '文', 'ă', 'ñ'];

  const ScriptDiscs({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ExcludeSemantics(
      child: Transform.translate(
        offset: const Offset(-2, 0),
        child: Row(
          children: [
            for (final letter in _letters)
              Align(
                alignment: Alignment.centerLeft,
                widthFactor: 0.78,
                child: CircleAvatar(
                  radius: 19,
                  backgroundColor: colors.surfaceContainerHigh,
                  child: CircleAvatar(
                    radius: 17,
                    backgroundColor: colors.primaryContainer,
                    child: Text(
                      letter,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
