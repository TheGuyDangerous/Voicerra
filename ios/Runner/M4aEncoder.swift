import AVFoundation

enum M4aEncoder {
  static func encode(from source: String, to target: String) throws {
    let input = try AVAudioFile(forReading: URL(fileURLWithPath: source))
    let format = input.processingFormat
    let settings: [String: Any] = [
      AVFormatIDKey: kAudioFormatMPEG4AAC,
      AVSampleRateKey: format.sampleRate,
      AVNumberOfChannelsKey: format.channelCount,
      AVEncoderBitRateKey: 64000,
    ]
    let output = try AVAudioFile(forWriting: URL(fileURLWithPath: target), settings: settings)
    guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: 65536) else { return }
    while input.framePosition < input.length {
      try input.read(into: buffer)
      try output.write(from: buffer)
    }
  }
}
