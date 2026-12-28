import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/fitted_titles.dart';

class FittedPage extends StatelessWidget {
  final Widget child;

  const FittedPage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Theme(
      data: theme.copyWith(
        textTheme: fittedTitles(
          theme.textTheme,
          MediaQuery.sizeOf(context),
          MediaQuery.textScalerOf(context),
        ),
      ),
      child: child,
    );
  }
}
