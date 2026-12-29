import 'dart:async';

import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';

extension DownloadWifi on ModelDownloads {
  Future<void> setRequiresWifi(PhoneModel model, bool requiresWifi) async {
    final state = stateOf(model);
    if (state == null || state.isChecking) return;
    if (stopping.containsKey(model.id)) return;
    final stopped = stopping[model.id] = Completer<void>();
    show(model, state.copyWith(requiresWifi: requiresWifi));
    try {
      await downloader.cancel(model);
      await stopped.future.timeout(
        const Duration(seconds: 5),
        onTimeout: () {},
      );
    } finally {
      stopping.remove(model.id);
    }
    if (stateOf(model)?.step != DownloadStep.running) return;
    await start(model, requiresWifi: requiresWifi);
  }
}
