import 'package:material_ui/material_ui.dart';

class NothingFound extends StatelessWidget {
  const NothingFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(
        'No note has these words.',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
