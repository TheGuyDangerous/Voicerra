import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/widgets/models/model_sheet_state.dart';

Future<bool> askForSpeechModel(
  BuildContext context, [
  ModelDownloads? downloads,
]) async {
  final source = downloads ?? ModelDownloads.instance;
  if (await source.store.isInstalled(speechModel)) return true;
  if (!context.mounted) return false;
  return await showModelSheet(context, source, closesWhenReady: true) ?? false;
}

Future<bool?> showModelSheet(
  BuildContext context,
  ModelDownloads downloads, {
  bool closesWhenReady = false,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => ModelSheet(
      model: speechModel,
      downloads: downloads,
      closesWhenReady: closesWhenReady,
    ),
  );
}

class ModelSheet extends StatefulWidget {
  final PhoneModel model;
  final ModelDownloads downloads;
  final bool closesWhenReady;

  const ModelSheet({
    super.key,
    required this.model,
    required this.downloads,
    required this.closesWhenReady,
  });

  @override
  State<ModelSheet> createState() => ModelSheetState();
}
