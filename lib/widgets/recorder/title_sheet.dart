import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/recorder/title_sheet_state.dart';

Future<String?> showTitleSheet(
  BuildContext context, {
  required String heading,
  required String label,
  String initial = '',
}) {
  return showAppSheet<String>(
    context,
    TitleSheet(heading: heading, label: label, initial: initial),
  );
}

class TitleSheet extends StatefulWidget {
  final String heading;
  final String label;
  final String initial;

  const TitleSheet({
    super.key,
    required this.heading,
    required this.label,
    this.initial = '',
  });

  @override
  State<TitleSheet> createState() => TitleSheetState();
}
