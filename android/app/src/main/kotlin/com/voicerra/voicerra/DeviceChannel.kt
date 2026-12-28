package com.voicerra.voicerra

import android.app.job.JobScheduler
import android.content.Context
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

object DeviceChannel {
    fun register(engine: FlutterEngine, context: Context) {
        val app = context.applicationContext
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
                    "encodeM4a" -> AudioExport.encode(call, result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun hasTransferJobs(context: Context): Boolean {
        val jobs = context.getSystemService(Context.JOB_SCHEDULER_SERVICE) as JobScheduler?
        return jobs?.allPendingJobs?.isNotEmpty() == true
    }
}
