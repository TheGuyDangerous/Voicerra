import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/title_sheet_state.dart';

Future<String?> showTitleSheet(
  BuildContext context, {
  required String heading,
  required String label,
}) {
  final theme = Theme.of(context);

  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: theme.colorScheme.onSecondary,
    builder: (_) => TitleSheet(heading: heading, label: label),
  );
}

class TitleSheet extends StatefulWidget {
  final String heading;
  final String label;

  const TitleSheet({super.key, required this.heading, required this.label});

  @override
  State<TitleSheet> createState() => TitleSheetState();
}
