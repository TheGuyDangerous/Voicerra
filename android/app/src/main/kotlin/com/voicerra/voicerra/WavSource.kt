package com.voicerra.voicerra

import java.io.File
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder

class WavSource(path: String) : AutoCloseable {
    private val file = RandomAccessFile(File(path), "r")
    private var bytesLeft = 0
    var sampleRate = 0
        private set
    var channels = 0
        private set

    init {
        file.seek(12)
        while (bytesLeft == 0 && file.filePointer + 8 <= file.length()) {
            val chunk = read(8)
            val name = String(chunk.array(), 0, 4)
            val size = chunk.getInt(4)
            when (name) {
                "fmt " -> readFormat(size)
                "data" -> bytesLeft = size
                else -> file.seek(file.filePointer + size + size % 2)
            }
        }
        require(sampleRate > 0 && bytesLeft > 0) { "no audio" }
    }

    fun next(target: ByteBuffer): Int {
        val audio = ByteArray(minOf(target.remaining(), bytesLeft))
        file.readFully(audio)
        target.put(audio)
        bytesLeft -= audio.size
        return audio.size
    }

    override fun close() = file.close()

    private fun readFormat(size: Int) {
        val format = read(size)
        channels = format.getShort(2).toInt()
        sampleRate = format.getInt(4)
    }

    private fun read(size: Int): ByteBuffer {
        val bytes = ByteArray(size)
        file.readFully(bytes)
        return ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
    }
}
