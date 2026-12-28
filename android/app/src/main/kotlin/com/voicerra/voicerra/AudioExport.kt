package com.voicerra.voicerra

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlin.concurrent.thread

object AudioExport {
    fun encode(call: MethodCall, result: MethodChannel.Result) {
        val from = call.argument<String>("from")!!
        val to = call.argument<String>("to")!!
        val main = Handler(Looper.getMainLooper())
        thread {
            val outcome = runCatching { WavSource(from).use { encode(it, to) } }
            main.post {
                outcome
                    .onSuccess { result.success(null) }
                    .onFailure { result.error("encode", it.message, null) }
            }
        }
    }

    private fun encode(source: WavSource, to: String) {
        val encoder = M4aEncoder(source, to)
        try {
            encoder.run()
        } finally {
            encoder.release()
        }
    }
}
