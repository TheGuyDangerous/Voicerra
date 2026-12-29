import 'package:material_ui/material_ui.dart';

class CoveredEntry extends StatelessWidget {
  final Widget child;

  const CoveredEntry({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final above = ModalRoute.of(context)!.secondaryAnimation!;

    return ListenableBuilder(
      listenable: above,
      builder: (context, child) =>
          Offstage(offstage: above.isCompleted, child: child),
      child: child,
    );
  }
}
