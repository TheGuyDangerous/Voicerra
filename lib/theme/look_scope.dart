import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_controller.dart';

class LookScope extends InheritedNotifier<LookController> {
  const LookScope({
    super.key,
    required LookController controller,
    required super.child,
  }) : super(notifier: controller);

  static LookController of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LookScope>()!.notifier!;
  }
}
