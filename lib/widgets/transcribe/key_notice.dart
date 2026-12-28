import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen.dart';

class KeyNotice extends StatelessWidget {
  final VoidCallback onKeyChanged;

  const KeyNotice({super.key, required this.onKeyChanged});

  Future<void> _openKeyScreen(BuildContext context) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const CloudKeyScreen()));
    onKeyChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerHigh,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 12,
          children: [
            Icon(Icons.cloud_off, size: 30, color: theme.colorScheme.onSurface),
            Text(
              'Online transcription is off',
              style: theme.textTheme.titleMedium,
            ),
            Text(
              'Add your Google Cloud service-account key to transcribe audio '
              'files. Offline transcription on the Home tab still works '
              'without it.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            FilledButton(
              onPressed: () => _openKeyScreen(context),
              child: const Text('Add key'),
            ),
          ],
        ),
      ),
    );
  }
}
