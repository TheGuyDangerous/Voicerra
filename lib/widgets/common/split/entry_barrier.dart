import 'package:material_ui/material_ui.dart';

class EntryBarrier extends StatelessWidget {
  final bool isBeside;

  const EntryBarrier({super.key, required this.isBeside});

  @override
  Widget build(BuildContext context) {
    if (isBeside) return const SizedBox.shrink();
    return const ModalBarrier(dismissible: false);
  }
}
