import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/models/download_choice_state.dart';

class DownloadChoice extends StatefulWidget {
  final ValueChanged<bool> onDownload;

  const DownloadChoice({super.key, required this.onDownload});

  @override
  State<DownloadChoice> createState() => DownloadChoiceState();
}
