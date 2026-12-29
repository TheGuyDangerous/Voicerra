import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<T?> showPanel<T>(
  BuildContext context,
  Widget panel, {
  required Object entry,
}) {
  final route = ModalRoute.of(context);
  final hasPane = route is ListRoute || route is EntryRoute;
  if (!hasPane || WindowLayout.of(context) != WindowLayout.wide) {
    return showAppSheet<T>(context, panel);
  }
  return openEntry<T>(context, entry: entry, builder: (_) => panel);
}
