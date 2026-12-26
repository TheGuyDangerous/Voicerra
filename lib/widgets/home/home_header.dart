import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';

class HomeHeader extends StatelessWidget {
  final bool isListening;
  final VoidCallback onTap;

  const HomeHeader({super.key, required this.isListening, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PageHeader(
      title: 'Voicerra',
      trailing: HeaderButton(
        icon: Iconsax.microphone_copy,
        tooltip: isListening ? 'Stop listening' : 'Start listening',
        onTap: onTap,
      ),
    );
  }
}
