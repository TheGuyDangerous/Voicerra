import 'package:material_ui/material_ui.dart';

class KeyboardSpace extends StatelessWidget {
  const KeyboardSpace({super.key});

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: MediaQuery.viewInsetsOf(context).bottom);
}
