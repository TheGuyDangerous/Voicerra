import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';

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
    final theme = Theme.of(context);
    final isCalm = LookScope.of(context).look == Look.calm;
    final subtitle = this.subtitle;

    return PageFrame(
      title: title,
      button: SizedBox(height: HeaderButton.size),
      mostWidth: 560,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (subtitle != null)
              Padding(
                padding: EdgeInsets.only(left: isCalm ? 0 : 13, bottom: 20),
                child: Text(
                  subtitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ...children,
          ],
        ),
      ],
    );
  }
}
