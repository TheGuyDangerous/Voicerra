import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/models/phone_models.dart';
import 'package:voicerra/services/models/voice_models.dart';
import 'package:voicerra/utils/voice/order_problem.dart';

class WarmVoice {
  final VoiceController controller;
  final ModelDownloads downloads;
  bool _isWarming = false;

  WarmVoice(this.controller, ModelDownloads? downloads)
    : downloads = downloads ?? ModelDownloads.instance;

  bool get _isNeeded =>
      !controller.text.isEmpty &&
      !controller.maker.engine.isLoaded &&
      !controller.maker.isMaking &&
      ModelTurn.instance.isFree;

  void start() => controller.text.addListener(_warm);

  Future<void> _warm() async {
    if (_isWarming || !_isNeeded) return;
    _isWarming = true;
    try {
      await _load();
    } catch (_) {
    } finally {
      _isWarming = false;
    }
  }

  Future<void> _load() async {
    final order = controller.order;
    final kind = order.kind(canReadHindi: canReadHindiInOwnVoice);
    if (kind == null) return;
    if (orderProblem(order, canReadHindi: canReadHindiInOwnVoice) != null) {
      return;
    }
    if (!await downloads.store.isInstalled(voiceModels[kind]!)) return;
    if (!_isNeeded) return;
    await controller.maker.engine.read(
      kind,
      VoiceLine(text: 'Hello.', language: order.language, voice: order.voice),
    );
  }
}
