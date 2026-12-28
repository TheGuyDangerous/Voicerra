import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/look/look_choice.dart';
import 'package:voicerra/widgets/welcome/welcome_page.dart';

class LookPage extends StatelessWidget {
  const LookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomePage(
      title: 'Pick\na look',
      text:
          'Calm is one sentence on a quiet page. Studio is cards. '
          'You can change it in Settings.',
      children: [LookChoice(controller: LookScope.of(context))],
    );
  }
}
