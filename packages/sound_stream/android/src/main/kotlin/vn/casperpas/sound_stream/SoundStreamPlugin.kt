package vn.casperpas.sound_stream

import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import kotlin.concurrent.thread

class SoundStreamPlugin : FlutterPlugin, EventChannel.StreamHandler {
    private lateinit var channel: EventChannel
    private val mainThread = Handler(Looper.getMainLooper())

    @Volatile
    private var recorder: AudioRecord? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = EventChannel(binding.binaryMessenger, "vn.casperpas.sound_stream")
        channel.setStreamHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setStreamHandler(null)
        stop()
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
        stop()
        try {
            start(arguments as? Int ?: 16000, events)
        } catch (e: SecurityException) {
            events.error("PermissionDenied", "The microphone is not allowed", null)
        } catch (e: RuntimeException) {
            events.error("FailedToRecord", "The microphone could not be opened", e.message)
        }
    }

    override fun onCancel(arguments: Any?) {
        stop()
    }

    private fun start(sampleRate: Int, events: EventChannel.EventSink) {
        val channelConfig = AudioFormat.CHANNEL_IN_MONO
        val encoding = AudioFormat.ENCODING_PCM_16BIT
        val chunkSize = AudioRecord.getMinBufferSize(sampleRate, channelConfig, encoding)
        val source = MediaRecorder.AudioSource.MIC
        val current = AudioRecord(source, sampleRate, channelConfig, encoding, chunkSize * 2)
        if (current.state != AudioRecord.STATE_INITIALIZED) {
            current.release()
            throw IllegalStateException("AudioRecord is not initialized")
        }
        current.startRecording()
        recorder = current
        thread(name = "sound_stream") { read(current, chunkSize, events) }
    }

    private fun read(current: AudioRecord, chunkSize: Int, events: EventChannel.EventSink) {
        val buffer = ByteArray(chunkSize)
        while (recorder === current) {
            val size = current.read(buffer, 0, buffer.size)
            if (size <= 0) break
            val chunk = buffer.copyOf(size)
            mainThread.post { events.success(chunk) }
        }
        current.release()
    }

    private fun stop() {
        val current = recorder ?: return
        recorder = null
        current.stop()
    }
}
