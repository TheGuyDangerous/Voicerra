import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class ShareButton extends StatelessWidget {
  final VoidCallback onTap;

  const ShareButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return HeaderButton(
      icon: Iconsax.export_1_copy,
      tooltip: 'Share',
      onTap: onTap,
    );
  }
}
