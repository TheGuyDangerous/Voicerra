import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';

class StayWhileMaking extends StatelessWidget {
  final VoiceController controller;
  final Widget child;

  const StayWhileMaking({
    super.key,
    required this.controller,
    required this.child,
  });

  Future<void> _ask(BuildContext context) async {
    const question = 'Stop making the audio ?';
    if (!await confirmDelete(context, question: question)) return;
    if (!context.mounted) return;
    controller.stop();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isPage = !(ModalRoute.of(context)?.isFirst ?? true);

    return ListenableBuilder(
      listenable: controller.maker,
      builder: (context, child) => PopScope<Object?>(
        canPop: !isPage || !controller.maker.isMaking,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _ask(context);
        },
        child: child!,
      ),
      child: child,
    );
  }
}
