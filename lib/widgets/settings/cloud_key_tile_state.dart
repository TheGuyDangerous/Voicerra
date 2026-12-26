import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';
import 'package:voicerra/widgets/settings/cloud_key_tile.dart';
import 'package:voicerra/widgets/settings/settings_tile.dart';

class CloudKeyTileState extends State<CloudKeyTile> {
  bool _hasKey = false;

  @override
  void initState() {
    super.initState();
    _loadKey();
  }

  Future<void> _loadKey() async {
    final key = await const CloudKeyService().load();
    if (mounted) setState(() => _hasKey = key != null);
  }

  Future<void> _openKeyScreen() async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const CloudKeyScreen()));
    await _loadKey();
  }

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      icon: const Icon(Icons.cloud_outlined),
      title: 'Online transcription',
      subtitle: _hasKey
          ? 'Google Cloud key configured'
          : 'Add a Google Cloud key to turn it on',
      onTap: _openKeyScreen,
    );
  }
}
