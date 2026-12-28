import 'dart:ui' as ui;

import 'package:intl/intl.dart';

ui.TextDirection directionOf(String text) => Bidi.detectRtlDirectionality(text)
    ? ui.TextDirection.rtl
    : ui.TextDirection.ltr;
