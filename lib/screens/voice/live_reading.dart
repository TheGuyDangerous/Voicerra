import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voicerra/screens/voice/live_piece.dart';
import 'package:voicerra/services/voice/live_parts.dart';

class LiveReading with ChangeNotifier {
  LiveParts _parts = LiveParts();
  LivePiece? _piece;
  Completer<Duration?>? _handOver;
  bool _isDisposed = false;
  bool isPaused = false;

  bool get isOn => _piece != null || _parts.isWaiting;

  void begin() {
    stop();
    _parts = LiveParts();
    isPaused = false;
  }

  void add(String path, Duration end) {
    _parts.add(path, end);
    _playNext();
    _change();
  }

  Future<Duration?> handOver() {
    _parts.isOpen = false;
    final place = _handOver = Completer<Duration?>();
    _change();
    return place.future;
  }

  void pause() {
    _piece?.pause();
    _follow(true);
  }

  void toggle() {
    if (!isPaused) return pause();
    isPaused = false;
    _piece == null ? _playNext() : _piece!.play();
    _change();
  }

  void stop() {
    _handOver?.complete(null);
    _handOver = null;
    _close();
  }

  Future<void> _playNext() async {
    if (_piece != null || isPaused || !_parts.hasNext) return;
    final piece = _piece = LivePiece(onPaused: _follow, onEnd: _moveOn);
    try {
      await piece.open(_parts.cut());
      if (_piece == piece && !isPaused) piece.play();
    } catch (_) {
      if (_piece == piece) _close();
    }
  }

  void _follow(bool isNowPaused) {
    isPaused = isNowPaused;
    _change();
  }

  void _moveOn() {
    _parts.moveOn();
    _release();
    _playNext();
  }

  void _close() {
    _parts.isOpen = false;
    _release();
  }

  void _release() {
    _piece?.close();
    _piece = null;
    _change();
  }

  void _change() {
    if (_handOver != null && (_piece == null || isPaused)) {
      _handOver!.complete(_parts.start + (_piece?.position ?? Duration.zero));
      _handOver = null;
    }
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    stop();
    super.dispose();
  }
}
