import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen_state.dart';
import 'package:voicerra/utils/files.dart';

class CloudKeyScreen extends StatefulWidget {
  final Future<List<int>?> Function() pickKeyFile;

  const CloudKeyScreen({super.key, this.pickKeyFile = pickKeyFromStorage});

  @override
  State<CloudKeyScreen> createState() => CloudKeyScreenState();
}
