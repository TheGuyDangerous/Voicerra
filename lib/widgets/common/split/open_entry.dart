import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

Future<T?> openEntry<T>(
  BuildContext context, {
  required Object entry,
  required WidgetBuilder builder,
}) {
  final from = ModalRoute.of(context);
  final navigator = Navigator.of(context);
  final list = switch (from) {
    ListRoute() => from,
    EntryRoute() => from.list,
    _ => null,
  };
  if (list == null) {
    return navigator.push(MaterialPageRoute<T>(builder: builder));
  }

  final open = list.chosen.value;
  if (from == list && open?.$2 == entry) {
    navigator.popUntil((route) => route == open?.$1);
    return Future.value();
  }
  final route = EntryRoute<T>(
    list: list,
    isFirstEntry: from == list,
    builder: builder,
  );
  if (route.isFirstEntry) list.chosen.value = (route, entry);
  return navigator.pushAndRemoveUntil(route, (route) => route == from);
}

void closeEntries(BuildContext context) {
  final list = ListRoute.of(context);
  if (list == null) return;
  Navigator.of(context).popUntil((route) => route == list);
}

void renameOpenEntry(BuildContext context, Object entry) {
  final route = ModalRoute.of(context);
  if (route is! EntryRoute || !route.isFirstEntry) return;
  if (route.isActive) route.list.chosen.value = (route, entry);
}
