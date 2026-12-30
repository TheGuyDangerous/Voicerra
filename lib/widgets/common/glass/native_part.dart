import 'dart:convert';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:voicerra/widgets/common/glass/native_look.dart';
import 'package:voicerra/widgets/common/glass/native_touches.dart';

class NativePart extends StatefulWidget {
  final String type;
  final Map<String, Object?> look;
  final ValueChanged<Object?>? onChanged;
  final TouchRecognizers? touches;

  const NativePart({
    super.key,
    required this.type,
    this.look = const {},
    this.onChanged,
    this.touches,
  });

  @override
  State<NativePart> createState() => _NativePartState();
}

class _NativePartState extends State<NativePart> {
  MethodChannel? _channel;
  String _shown = '';

  Map<String, Object?> _look() => {...nativeLook(context), ...widget.look};

  Map<String, Object?> _made() {
    final look = _look();
    if (_channel == null && _shown.isEmpty) _shown = jsonEncode(look);
    return look;
  }

  void _onCreated(int id) {
    _channel = MethodChannel('voicerra/glass/$id')
      ..setMethodCallHandler((call) async {
        _shown = '';
        if (mounted) widget.onChanged?.call(call.arguments);
      });
    _show();
  }

  void _show() {
    final look = _look();
    final encoded = jsonEncode(look);
    if (_channel == null || encoded == _shown) return;
    _shown = encoded;
    _channel!.invokeMethod<void>('show', look);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _show();
  }

  @override
  void didUpdateWidget(NativePart oldWidget) {
    super.didUpdateWidget(oldWidget);
    _show();
  }

  @override
  void dispose() {
    _channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UiKitView(
      viewType: 'voicerra/glass_${widget.type}',
      creationParams: _made(),
      creationParamsCodec: const StandardMessageCodec(),
      gestureRecognizers: widget.onChanged == null
          ? null
          : widget.touches ?? NativeTouches.insideLists,
      hitTestBehavior: widget.onChanged == null
          ? PlatformViewHitTestBehavior.transparent
          : PlatformViewHitTestBehavior.opaque,
      onPlatformViewCreated: _onCreated,
    );
  }
}
