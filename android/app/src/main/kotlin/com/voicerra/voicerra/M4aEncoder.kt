package com.voicerra.voicerra

import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.media.MediaMuxer

class M4aEncoder(private val source: WavSource, target: String) {
    private val format =
        MediaFormat.createAudioFormat(MediaFormat.MIMETYPE_AUDIO_AAC, source.sampleRate, source.channels).apply {
            setInteger(MediaFormat.KEY_AAC_PROFILE, MediaCodecInfo.CodecProfileLevel.AACObjectLC)
            setInteger(MediaFormat.KEY_BIT_RATE, 64_000)
            setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, 16_384)
        }
    private val codec = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_AUDIO_AAC)
    private val muxer = MediaMuxer(target, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
    private var bytesGiven = 0L
    private var isGiven = false
    private var track = 0

    fun run() {
        codec.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
        codec.start()
        val info = MediaCodec.BufferInfo()
        while (info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM == 0) {
            if (!isGiven) give()
            take(info)
        }
        codec.stop()
        muxer.stop()
    }

    fun release() {
        codec.release()
        muxer.release()
    }

    private fun give() {
        val index = codec.dequeueInputBuffer(WAIT_MICROSECONDS)
        if (index < 0) return
        val time = bytesGiven * 1_000_000 / (source.sampleRate * source.channels * 2)
        val size = source.next(codec.getInputBuffer(index)!!)
        bytesGiven += size
        isGiven = size == 0
        val flags = if (isGiven) MediaCodec.BUFFER_FLAG_END_OF_STREAM else 0
        codec.queueInputBuffer(index, 0, size, time, flags)
    }

    private fun take(info: MediaCodec.BufferInfo) {
        val index = codec.dequeueOutputBuffer(info, WAIT_MICROSECONDS)
        if (index == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
            track = muxer.addTrack(codec.outputFormat)
            muxer.start()
        }
        if (index < 0) {
            info.flags = 0
            return
        }
        val isSetup = info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG != 0
        if (!isSetup && info.size > 0) muxer.writeSampleData(track, codec.getOutputBuffer(index)!!, info)
        codec.releaseOutputBuffer(index, false)
    }

    private companion object {
        const val WAIT_MICROSECONDS = 10_000L
    }
}
