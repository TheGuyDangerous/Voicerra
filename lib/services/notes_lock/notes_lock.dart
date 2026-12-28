import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/services/notes_lock/app_preview.dart';
import 'package:voicerra/services/notes_lock/phone_unlock.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

class NotesLock with ChangeNotifier {
  static const String _key = 'notes_lock';
  static const Duration patience = Duration(seconds: 30);
  static NotesLock instance = NotesLock();

  final PhoneUnlock phone;
  final DateTime Function() now;
  AppLifecycleListener? _lifecycle;
  DateTime? _leftAt;
  bool _isOn = false;
  bool _isLocked = false;
  bool _isCovered = false;
  bool _isAsking = false;

  NotesLock({this.phone = const PhoneUnlock(), this.now = DateTime.now});

  bool get isOn => _isOn;
  bool get isLocked => _isOn && _isLocked;
  bool get isHidden => _isOn && (_isLocked || _isCovered);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _isOn = prefs.getBool(_key) ?? false;
    _isLocked = _isOn;
    _lifecycle ??= AppLifecycleListener(onStateChange: _follow);
    notifyListeners();
  }

  Future<UnlockResult> unlock() async {
    final result = await _ask('Unlock your notes');
    if (result == UnlockResult.opened) _change(isLocked: false);
    if (result == UnlockResult.noPhoneLock) await _setOn(false);
    return result;
  }

  Future<UnlockResult> turn(bool isOn) async {
    final reason = isOn ? 'Turn the notes lock on' : 'Turn the notes lock off';
    final result = await _ask(reason);
    final isGone = result == UnlockResult.noPhoneLock && !isOn;
    if (result == UnlockResult.opened || isGone) await _setOn(isOn);
    return result;
  }

  Future<UnlockResult> _ask(String reason) async {
    if (_isAsking) return UnlockResult.cancelled;
    _isAsking = true;
    try {
      return await phone.ask(reason);
    } finally {
      _isAsking = false;
    }
  }

  Future<void> _setOn(bool isOn) async {
    _isOn = isOn;
    _change(isLocked: false);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isOn);
  }

  void _change({required bool isLocked}) {
    _isLocked = isLocked;
    _leftAt = null;
    notifyListeners();
    const AppPreview().hide(_isOn && !isLocked).ignore();
  }

  void _follow(AppLifecycleState state) {
    final isIphone = defaultTargetPlatform == TargetPlatform.iOS;
    _isCovered = isIphone && state != AppLifecycleState.resumed;
    if (state == AppLifecycleState.hidden) _leftAt ??= now();
    final isBack =
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.resumed;
    if (isBack) _comeBack();
    notifyListeners();
  }

  void _comeBack() {
    final leftAt = _leftAt;
    _leftAt = null;
    if (leftAt == null || !_isOn) return;
    final away = now().difference(leftAt);
    if (away.isNegative || away >= patience) _change(isLocked: true);
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }
}
