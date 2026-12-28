import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/native_look.dart';
import 'package:voicerra/widgets/common/glass/native_part.dart';
import 'package:voicerra/widgets/common/glass/native_touches.dart';

class GlassTabs extends StatelessWidget {
  static const Size _size = Size(345, 83);

  final List<AppTab> tabs;
  final int selected;
  final ValueChanged<int> onChanged;
  final Widget fallback;

  const GlassTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onChanged,
    required this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    if (!LiquidGlass.isAvailable) return fallback;

    return Align(
      heightFactor: 1,
      child: SizedBox.fromSize(
        size: _size,
        child: NativePart(
          type: 'tabs',
          touches: NativeTouches.all,
          look: {
            'tabs': [
              for (final tab in tabs)
                {
                  'title': tab.label,
                  'icon': iconLook(tab.glassIcon ?? tab.icon),
                },
            ],
            'selected': selected,
          },
          onChanged: (index) => onChanged(index! as int),
        ),
      ),
    );
  }
}
