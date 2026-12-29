import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/page_fade.dart';

class FrameBody extends StatelessWidget {
  final Widget? side;
  final Widget pages;
  final bool isUnderBar;

  const FrameBody({
    super.key,
    required this.side,
    required this.pages,
    required this.isUnderBar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        side ?? const SizedBox.shrink(),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeLeft: side != null,
            child: Stack(
              children: [
                Semantics(
                  container: true,
                  explicitChildNodes: true,
                  child: pages,
                ),
                if (isUnderBar)
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: PageFade(),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
