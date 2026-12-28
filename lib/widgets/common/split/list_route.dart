import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

class ListRoute extends MaterialPageRoute<void> {
  final ValueNotifier<(EntryRoute<Object?>, Object)?> chosen = ValueNotifier(
    null,
  );

  ListRoute({required super.builder, super.settings});

  static ListRoute? of(BuildContext context) {
    final route = ModalRoute.of(context);
    return route is ListRoute ? route : null;
  }

  void forget(EntryRoute<Object?> entry) {
    if (chosen.value?.$1 == entry) chosen.value = null;
  }

  @override
  void dispose() {
    chosen.dispose();
    super.dispose();
  }
}
