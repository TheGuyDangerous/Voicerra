import 'package:material_ui/material_ui.dart';

class CloudKeyInput extends StatelessWidget {
  final TextEditingController controller;
  final String? error;

  const CloudKeyInput({super.key, required this.controller, this.error});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: TextField(
        controller: controller,
        minLines: 4,
        maxLines: 8,
        autocorrect: false,
        enableSuggestions: false,
        style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: theme.colorScheme.inversePrimary),
          ),
          labelText: 'Service-account key (JSON)',
          hintText: '{"type": "service_account", ...}',
          errorText: error,
          errorMaxLines: 4,
        ),
      ),
    );
  }
}
