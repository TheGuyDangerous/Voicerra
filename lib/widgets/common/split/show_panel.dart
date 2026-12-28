import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> showPanel(
  BuildContext context,
  Widget panel, {
  required Object entry,
}) {
  if (WindowLayout.of(context) != WindowLayout.wide) {
    return showAppSheet<void>(context, panel);
  }
  return openEntry<void>(context, entry: entry, builder: (_) => panel);
}
