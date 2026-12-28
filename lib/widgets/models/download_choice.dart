import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/widgets/models/download_choice_state.dart';

class DownloadChoice extends StatefulWidget {
  final PhoneModel model;
  final ModelDownloads downloads;

  const DownloadChoice({
    super.key,
    required this.model,
    required this.downloads,
  });

  @override
  State<DownloadChoice> createState() => DownloadChoiceState();
}
