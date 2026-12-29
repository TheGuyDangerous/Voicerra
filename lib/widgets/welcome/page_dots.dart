import 'package:material_ui/material_ui.dart';

class PageDots extends StatelessWidget {
  final int index;
  final int count;

  const PageDots({super.key, required this.index, required this.count});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Page ${index + 1} of $count',
      child: Row(
        spacing: 8,
        children: [
          for (int dot = 0; dot < count; dot++)
            CircleAvatar(
              radius: 4,
              backgroundColor: dot == index
                  ? colors.primary
                  : colors.outlineVariant,
            ),
        ],
      ),
    );
  }
}
