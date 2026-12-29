import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';
import 'package:voicerra/services/app_icon/app_icon_service.dart';

class AppIconController with ChangeNotifier {
  final AppIconService _service = const AppIconService();

  AppIcon? _icon;
  bool _hasFailed = false;
  bool _isBusy = false;
  bool _isDisposed = false;

  AppIcon? get icon => _icon;
  bool get hasFailed => _hasFailed;

  Future<void> load() => _run(() async {});

  Future<void> choose(AppIcon icon) async {
    if (icon == _icon) return;
    await _run(() => _service.choose(icon));
  }

  Future<void> _run(Future<void> Function() change) async {
    if (_isBusy) return;
    _isBusy = true;
    _hasFailed = !await _worked(change);
    await _worked(() async => _icon = await _service.current());
    _isBusy = false;
    if (!_isDisposed) notifyListeners();
  }

  Future<bool> _worked(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
