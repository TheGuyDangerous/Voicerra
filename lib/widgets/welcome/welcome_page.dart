import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/welcome/calm_welcome.dart';
import 'package:voicerra/widgets/welcome/studio_welcome.dart';
import 'package:voicerra/widgets/welcome/welcome_columns.dart';

class WelcomePage extends StatelessWidget {
  final String title;
  final String text;
  final List<Widget> children;

  const WelcomePage({
    super.key,
    required this.title,
    required this.text,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final look = LookScope.of(context).look;
    final intro = ByLook(
      calm: CalmWelcome(title: title, text: text),
      studio: StudioWelcome(title: title, text: text),
    );

    if (WindowLayout.of(context) != WindowLayout.phone) {
      return SafeArea(
        bottom: false,
        child: WelcomeColumns(intro: intro, children: children),
      );
    }

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.fromLTRB(look.pageEdge, 32, look.pageEdge, 16),
        children: [
          intro,
          for (final child in children)
            Padding(
              padding: EdgeInsets.only(top: look.gap),
              child: child,
            ),
        ],
      ),
    );
  }
}
