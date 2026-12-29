package com.voicerra.voicerra

import android.app.Activity
import android.app.job.JobScheduler
import android.content.Context
import android.os.Build
import android.os.Process
import android.view.WindowManager
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

object DeviceChannel {
    fun register(engine: FlutterEngine, activity: Activity) {
        val app = activity.applicationContext
        MethodChannel(engine.dartExecutor.binaryMessenger, "com.voicerra/device")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "freeBytes" -> result.success(app.filesDir.usableSpace)
                    "hasTransferJobs" -> result.success(hasTransferJobs(app))
                    "startRecordingService" -> {
                        RecordingService.start(app)
                        result.success(null)
                    }
                    "stopRecordingService" -> {
                        RecordingService.stop(app)
                        result.success(null)
                    }
                    "isRecordingServiceOn" -> result.success(RecordingService.isOn)
                    "canTranslate" -> result.success(canTranslate())
                    "hidePreview" -> {
                        hidePreview(activity, call.arguments == true)
                        result.success(null)
                    }
                    "appIcon" -> result.success(LauncherIcon.current(app))
                    "setAppIcon" -> {
                        LauncherIcon.choose(app, call.arguments as String?)
                        result.success(null)
                    }
                    "encodeM4a" -> AudioExport.encode(call, result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun hidePreview(activity: Activity, isHidden: Boolean) {
        val secure = WindowManager.LayoutParams.FLAG_SECURE
        when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU ->
                activity.setRecentsScreenshotEnabled(!isHidden)
            isHidden -> activity.window.addFlags(secure)
            else -> activity.window.clearFlags(secure)
        }
    }

    private fun canTranslate(): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.P && Process.is64Bit()

    private fun hasTransferJobs(context: Context): Boolean {
        val jobs = context.getSystemService(Context.JOB_SCHEDULER_SERVICE) as JobScheduler?
        return jobs?.allPendingJobs?.isNotEmpty() == true
    }
}
