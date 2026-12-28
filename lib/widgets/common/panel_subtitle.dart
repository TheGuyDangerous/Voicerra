import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class PanelSubtitle extends StatelessWidget {
  final String text;

  const PanelSubtitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCalm = LookScope.of(context).look == Look.calm;

    return Padding(
      padding: EdgeInsets.only(left: isCalm ? 0 : 13, bottom: 20),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
