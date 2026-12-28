import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class HearButton extends StatelessWidget {
  final String name;
  final bool isLoading;
  final bool isPlaying;
  final VoidCallback onTap;

  const HearButton({
    super.key,
    required this.name,
    required this.isLoading,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox.square(
        dimension: 48,
        child: Padding(
          padding: EdgeInsets.all(13),
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      );
    }

    final isCalm = LookScope.of(context).look == Look.calm;
    final playIcon = isCalm ? Iconsax.play_copy : Icons.play_arrow_rounded;

    return IconButton(
      onPressed: onTap,
      tooltip: isPlaying ? 'Stop $name' : 'Hear $name',
      icon: Icon(
        isPlaying ? Icons.stop_rounded : playIcon,
        size: isCalm ? 24 : 28,
      ),
    );
  }
}
