import 'dart:async';

import 'package:google_fonts/google_fonts.dart';

/// Runs before every test file: tests must never fetch fonts over the network.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await testMain();
}
