import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class ListenButton extends StatelessWidget {
  final bool isListening;
  final VoidCallback onTap;

  const ListenButton({
    super.key,
    required this.isListening,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return HeaderButton(
      icon: isListening ? Icons.stop_rounded : Iconsax.microphone_copy,
      tooltip: isListening ? 'Stop listening' : 'Start listening',
      isActive: isListening,
      onTap: onTap,
    );
  }
}
