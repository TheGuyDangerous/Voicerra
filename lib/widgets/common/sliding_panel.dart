import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/sliding_panel_state.dart';

class SlidingPanel extends StatefulWidget {
  final Widget body;
  final List<Widget> children;

  const SlidingPanel({super.key, required this.body, required this.children});

  @override
  State<SlidingPanel> createState() => SlidingPanelState();
}
