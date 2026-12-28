import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

typedef TouchRecognizers = Set<Factory<OneSequenceGestureRecognizer>>;

class NativeTouches {
  static final TouchRecognizers all = {
    const Factory<EagerGestureRecognizer>(EagerGestureRecognizer.new),
  };

  static final TouchRecognizers insideLists = {
    const Factory<HorizontalDragGestureRecognizer>(
      HorizontalDragGestureRecognizer.new,
    ),
    Factory<LongPressGestureRecognizer>(
      () => LongPressGestureRecognizer(
        duration: const Duration(milliseconds: 150),
      ),
    ),
  };
}
