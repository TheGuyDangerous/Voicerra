import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/panel_handle.dart';

class PanelSheet extends StatelessWidget {
  final ScrollController scrollController;
  final bool isOpen;
  final VoidCallback onToggle;
  final List<Widget> children;

  const PanelSheet({
    super.key,
    required this.scrollController,
    required this.isOpen,
    required this.onToggle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Material(
      color: theme.colorScheme.onSecondary,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: ListView(
        controller: scrollController,
        padding: EdgeInsets.only(bottom: 24 + bottomInset),
        children: [
          PanelHandle(isOpen: isOpen, onTap: onToggle),
          ...children,
        ],
      ),
    );
  }
}
