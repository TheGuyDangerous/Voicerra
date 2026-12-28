import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/glass_sheet.dart';

Future<T?> showAppSheet<T>(BuildContext context, Widget sheet) {
  final isGlass = LiquidGlass.isAvailable;

  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 560),
    elevation: isGlass ? 0 : null,
    backgroundColor: isGlass ? Colors.transparent : null,
    builder: (_) => isGlass ? GlassSheet(child: sheet) : sheet,
  );
}
