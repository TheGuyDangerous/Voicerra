import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';

class ListeningStrip extends StatelessWidget {
  final ListeningController controller;
  final Widget child;

  const ListeningStrip({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, controller.isInView]),
      builder: (context, _) {
        if (!controller.isOn || controller.isInView.value) {
          return const SizedBox.shrink();
        }
        return child;
      },
    );
  }
}
