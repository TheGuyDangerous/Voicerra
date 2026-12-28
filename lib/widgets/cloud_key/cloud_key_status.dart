import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/cloud_key.dart';

class CloudKeyStatus extends StatelessWidget {
  final CloudKey? cloudKey;
  final VoidCallback onRemove;

  const CloudKeyStatus({
    super.key,
    required this.cloudKey,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cloudKey = this.cloudKey;

    if (cloudKey == null) {
      return Card(
        color: theme.colorScheme.surfaceContainerHigh,
        child: const ListTile(
          leading: Icon(Icons.cloud_off),
          title: Text('No key configured'),
          subtitle: Text('Online transcription is off.'),
        ),
      );
    }
    return Card(
      color: theme.colorScheme.surfaceContainerHigh,
      child: ListTile(
        leading: const Icon(Icons.cloud_done),
        title: const Text('Key configured'),
        subtitle: Text(
          '${cloudKey.clientEmail}\nProject: ${cloudKey.projectId ?? 'unknown'}',
        ),
        trailing: IconButton(
          onPressed: onRemove,
          tooltip: 'Remove key',
          icon: const Icon(Iconsax.trash_copy),
        ),
      ),
    );
  }
}
