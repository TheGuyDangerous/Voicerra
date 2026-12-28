package com.voicerra.voicerra

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        DeviceChannel.register(flutterEngine, this)
        deleteSharedPreferences("FlutterSecureStorage")
    }

    override fun popSystemNavigator(): Boolean = RecordingService.isOn && moveTaskToBack(true)

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        RecordingService.stop(this)
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
