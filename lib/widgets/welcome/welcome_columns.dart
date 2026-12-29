import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';

class WelcomeColumns extends StatelessWidget {
  final Widget intro;
  final List<Widget> children;

  const WelcomeColumns({
    super.key,
    required this.intro,
    required this.children,
  });

  static double widthOf(BuildContext context) =>
      WindowLayout.of(context)
          .choose(phone: 0, medium: 560, wide: 960)
          .toDouble();

  @override
  Widget build(BuildContext context) {
    final look = LookScope.of(context).look;
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final isStudio = look == Look.studio;
    final items = Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: look.gap,
      children: children,
    );

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: widthOf(context),
          child: isWide
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: isStudio
                        ? CrossAxisAlignment.stretch
                        : CrossAxisAlignment.center,
                    spacing: isStudio ? look.gap : 64,
                    children: [
                      Expanded(child: intro),
                      Expanded(child: items),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: look.gap,
                  children: [intro, items],
                ),
        ),
      ),
    );
  }
}
