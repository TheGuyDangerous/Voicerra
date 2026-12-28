import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/calm/word_action.dart';

class WordActions extends StatelessWidget {
  final List<WordAction> actions;

  const WordActions({super.key, required this.actions});

  @override
  Widget build(BuildContext context) {
    final edge = Look.calm.pageEdge;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(height: 1, indent: edge, endIndent: edge),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge, vertical: 10),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: MediaQuery.sizeOf(context).width - 2 * edge,
              ),
              child: Row(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: actions,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
