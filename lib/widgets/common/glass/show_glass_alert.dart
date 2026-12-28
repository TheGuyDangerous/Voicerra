import 'package:material_ui/material_ui.dart';

import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/glass_alert_action.dart';
import 'package:voicerra/widgets/common/glass/native_look.dart';

Future<T?> showGlassAlert<T>({
  required BuildContext context,
  required String title,
  required List<GlassAlertAction<T>> actions,
  required WidgetBuilder fallback,
}) async {
  if (!LiquidGlass.isAvailable) {
    return showDialog<T>(context: context, builder: fallback);
  }
  final index = await LiquidGlass.channel.invokeMethod<int>('alert', {
    ...nativeLook(context),
    'title': title,
    'actions': [for (final action in actions) action.look],
  });
  return index == null ? null : actions[index].value;
}
