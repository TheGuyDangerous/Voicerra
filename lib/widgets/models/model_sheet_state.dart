import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/models/download_choice.dart';
import 'package:voicerra/widgets/models/download_progress.dart';
import 'package:voicerra/widgets/models/installed_model.dart';
import 'package:voicerra/widgets/models/model_card.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';

class ModelSheetState extends State<ModelSheet> {
  late bool _isInstalled = widget.isInstalled;

  @override
  void initState() {
    super.initState();
    widget.downloads.addListener(_refresh);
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
    final isOpen = ModalRoute.of(context)?.isCurrent ?? false;
    if (isInstalled && widget.closesWhenReady && !_isInstalled && isOpen) {
      Navigator.pop(context, true);
    }
    setState(() => _isInstalled = isInstalled);
  }

  Future<void> _delete() async {
    const question = 'Delete this download ?';
    if (!await confirmDelete(context, question: question)) return;
    await widget.downloads.delete(widget.model);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = widget.model;
    final downloads = widget.downloads;
    final state = downloads.stateOf(model);
    final error = downloads.errorOf(model);

    return AppSheet(
      title: _isInstalled
          ? model.shortUse
          : widget.title ?? 'One download first',
      subtitle: _isInstalled ? model.installedText : model.purpose,
      children: [
        ModelCard(model: model),
        if (error != null) ...[
          const SizedBox(height: 12),
          Text(
            error,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (state != null)
          DownloadProgress(model: model, state: state, downloads: downloads)
        else if (_isInstalled)
          InstalledModel(onDelete: _delete)
        else
          DownloadChoice(model: model, downloads: downloads),
      ],
    );
  }
}
