import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/phone_models.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/format.dart';

class SettingsController with ChangeNotifier {
  final ModelDownloads downloads;
  final Set<String> _ready = {};
  bool _isDisposed = false;
  String version = '';

  SettingsController(this.downloads) {
    downloads.addListener(_refresh);
  }

  List<PhoneModel> get models => downloads.models.where(_isShown).toList();
  Iterable<PhoneModel> get readyModels => models.where(isReady);
  int get readyBytes => readyModels.fold(0, (sum, model) => sum + model.bytes);

  bool isReady(PhoneModel model) => _ready.contains(model.id);

  bool _isShown(PhoneModel model) =>
      !speechModels.contains(model) ||
      isReady(model) ||
      downloads.stateOf(model) != null ||
      model == SpeechSettings.instance.modelFor();

  String? loadingOf(PhoneModel model) {
    final state = downloads.stateOf(model);
    if (state == null) return null;
    if (state.isPaused) return 'Paused';
    if (state.isChecking) return 'Checking';
    return '${100 * state.receivedBytes ~/ model.bytes}%';
  }

  String sizeOf(PhoneModel model) => formatFileSize(model.bytes);

  Future<void> load() async {
    version = (await PackageInfo.fromPlatform()).version;
    await _refresh();
  }

  Future<void> _refresh() async {
    for (final model in downloads.models) {
      if (await downloads.store.isInstalled(model)) {
        _ready.add(model.id);
      } else {
        _ready.remove(model.id);
      }
    }
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    downloads.removeListener(_refresh);
    super.dispose();
  }
}
