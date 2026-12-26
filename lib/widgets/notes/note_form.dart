import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';

class NoteForm extends StatelessWidget {
  final TextEditingController title;
  final TextEditingController description;

  const NoteForm({super.key, required this.title, required this.description});

  String? _checkFilled(String? text, String name) {
    return text!.isEmpty ? 'The $name cannot be empty' : null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        children: [
          TextFormField(
            controller: title,
            textInputAction: TextInputAction.next,
            style: theme.textTheme.titleLarge?.copyWith(
              color: mutedText,
              fontWeight: FontWeight.bold,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Title',
            ),
            validator: (text) => _checkFilled(text, 'title'),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: description,
            minLines: 10,
            maxLines: null,
            style: theme.textTheme.titleLarge,
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Type your dukh dard...',
            ),
            validator: (text) => _checkFilled(text, 'description'),
          ),
        ],
      ),
    );
  }
}
