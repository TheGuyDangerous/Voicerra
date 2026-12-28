import 'package:material_ui/material_ui.dart';

class NothingFound extends StatelessWidget {
  final String text;

  const NothingFound({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
