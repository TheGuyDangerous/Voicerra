import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/settings/app_icon_controller.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/look/icons/app_icon_grid.dart';

class AppIconChoice extends StatefulWidget {
  const AppIconChoice({super.key});

  @override
  State<AppIconChoice> createState() => _AppIconChoiceState();
}

class _AppIconChoiceState extends State<AppIconChoice> {
  final AppIconController _controller = AppIconController();

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionTitle(text: 'App icon'),
          if (_controller.hasFailed)
            Text(
              'The icon did not change. Try again.',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          const SizedBox(height: 12),
          AppIconGrid(
            selected: _controller.icon,
            onSelected: _controller.choose,
          ),
        ],
      ),
    );
  }
}
