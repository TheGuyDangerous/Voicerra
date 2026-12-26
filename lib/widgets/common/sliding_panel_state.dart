import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/panel_backdrop.dart';
import 'package:voicerra/widgets/common/panel_sheet.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';

class SlidingPanelState extends State<SlidingPanel> {
  static const double _closedSize = 0.3;
  static const double _openSize = 0.7;

  final DraggableScrollableController _controller =
      DraggableScrollableController();
  bool _isOpen = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _updateOpen(DraggableScrollableNotification notification) {
    final isOpen = notification.extent > (_closedSize + _openSize) / 2;
    if (isOpen != _isOpen) setState(() => _isOpen = isOpen);
    return false;
  }

  void _toggle() {
    _controller.animateTo(
      _isOpen ? _closedSize : _openSize,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FractionallySizedBox(
          alignment: Alignment.topCenter,
          heightFactor: 1 - _closedSize,
          child: SafeArea(
            bottom: false,
            child: CustomScrollView(
              primary: false,
              slivers: [
                SliverFillRemaining(hasScrollBody: false, child: widget.body),
              ],
            ),
          ),
        ),
        PanelBackdrop(isVisible: _isOpen, onTap: _toggle),
        NotificationListener<DraggableScrollableNotification>(
          onNotification: _updateOpen,
          child: DraggableScrollableSheet(
            controller: _controller,
            initialChildSize: _closedSize,
            minChildSize: _closedSize,
            maxChildSize: _openSize,
            snap: true,
            builder: (context, scrollController) => PanelSheet(
              scrollController: scrollController,
              isOpen: _isOpen,
              onToggle: _toggle,
              children: widget.children,
            ),
          ),
        ),
      ],
    );
  }
}
