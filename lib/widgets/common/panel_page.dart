import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/keyboard_space.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/panel_subtitle.dart';

class PanelPage extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const PanelPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;

    return PageFrame(
      title: title,
      button: SizedBox(height: HeaderButton.size),
      mostWidth: 560,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (subtitle != null) PanelSubtitle(text: subtitle),
            ...children,
            const KeyboardSpace(),
          ],
        ),
      ],
    );
  }
}
