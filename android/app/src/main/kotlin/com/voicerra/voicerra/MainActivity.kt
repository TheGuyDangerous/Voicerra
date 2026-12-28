package com.voicerra.voicerra

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        DeviceChannel.register(flutterEngine, this)
        deleteSharedPreferences("FlutterSecureStorage")
    }

    override fun finishAfterTransition() {
        if (RecordingService.isOn && moveTaskToBack(true)) return
        super.finishAfterTransition()
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        RecordingService.stop(this)
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
