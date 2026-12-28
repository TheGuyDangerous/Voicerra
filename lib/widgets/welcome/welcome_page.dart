import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/welcome/calm_welcome.dart';
import 'package:voicerra/widgets/welcome/studio_welcome.dart';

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

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.fromLTRB(look.pageEdge, 32, look.pageEdge, 16),
        children: [
          ByLook(
            calm: CalmWelcome(title: title, text: text),
            studio: StudioWelcome(title: title, text: text),
          ),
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
