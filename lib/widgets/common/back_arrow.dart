import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/glass/glass_icon_button.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

class BackArrow extends StatelessWidget {
  const BackArrow({super.key});

  void _goBack(BuildContext context) {
    closeEntries(context);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassIconButton(
      symbol: GlassIconButton.back,
      label: 'Back',
      onPressed: () => _goBack(context),
      fallback: Semantics(
        button: true,
        label: 'Back',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _goBack(context),
          child: SizedBox(
            width: 50,
            height: 62,
            child: Icon(
              Iconsax.arrow_left_2_copy,
              size: 28,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
