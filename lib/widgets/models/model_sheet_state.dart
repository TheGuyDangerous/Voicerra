import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/models/download_choice.dart';
import 'package:voicerra/widgets/models/download_progress.dart';
import 'package:voicerra/widgets/models/installed_model.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

class ModelSheetState extends State<ModelSheet> {
  bool? _isInstalled;

  @override
  void initState() {
    super.initState();
    widget.downloads.addListener(_refresh);
    _refresh();
  }

  @override
  void dispose() {
    widget.downloads.removeListener(_refresh);
    super.dispose();
  }

  Future<void> _refresh() async {
    final isLoading = widget.downloads.stateOf(widget.model) != null;
    final isInstalled =
        !isLoading && await widget.downloads.store.isInstalled(widget.model);
    if (!mounted) return;
    if (isInstalled && widget.closesWhenReady && _isInstalled != true) {
      Navigator.pop(context, true);
    }
    setState(() => _isInstalled = isInstalled);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = widget.model;
    final downloads = widget.downloads;
    final state = downloads.stateOf(model);
    final error = downloads.errorOf(model);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Speech model', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            '${model.purpose} ${model.name}, ${formatFileSize(model.bytes)}.',
          ),
          if (error != null) ...[
            const SizedBox(height: 12),
            Text(error, style: TextStyle(color: theme.colorScheme.error)),
          ],
          const SizedBox(height: 16),
          if (state != null)
            DownloadProgress(model: model, state: state, downloads: downloads)
          else if (_isInstalled == true)
            InstalledModel(onDelete: () => downloads.delete(model))
          else if (_isInstalled == false)
            DownloadChoice(
              onDownload: (requiresWifi) =>
                  downloads.start(model, requiresWifi: requiresWifi),
            ),
        ],
      ),
    );
  }
}
