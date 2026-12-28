import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/models/model_sheet_state.dart';

Future<bool> askForSpeechModel(
  BuildContext context, [
  ModelDownloads? downloads,
]) => askForModel(context, speechModel, downloads);

Future<bool> askForModel(
  BuildContext context,
  PhoneModel model, [
  ModelDownloads? downloads,
]) async {
  final source = downloads ?? ModelDownloads.instance;
  if (await source.store.isInstalled(model)) return true;
  if (!context.mounted) return false;
  final sheet = ModelSheet(
    model: model,
    downloads: source,
    isInstalled: false,
    closesWhenReady: true,
  );
  return await showAppSheet<bool>(context, sheet) ?? false;
}

class ModelSheet extends StatefulWidget {
  final PhoneModel model;
  final ModelDownloads downloads;
  final bool isInstalled;
  final bool closesWhenReady;

  const ModelSheet({
    super.key,
    required this.model,
    required this.downloads,
    required this.isInstalled,
    this.closesWhenReady = false,
  });

  @override
  State<ModelSheet> createState() => ModelSheetState();
}
