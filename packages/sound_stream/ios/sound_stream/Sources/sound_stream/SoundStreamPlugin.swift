import AVFoundation
import Flutter

public class SoundStreamPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
    private var engine: AVAudioEngine?

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterEventChannel(
            name: "vn.casperpas.sound_stream",
            binaryMessenger: registrar.messenger()
        )
        channel.setStreamHandler(SoundStreamPlugin())
    }

    public func onListen(
        withArguments arguments: Any?,
        eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {
        stop()
        do {
            try start(sampleRate: arguments as? Double ?? 16000, events: events)
            return nil
        } catch {
            stop()
            return FlutterError(
                code: "FailedToRecord",
                message: "The microphone could not be opened",
                details: error.localizedDescription
            )
        }
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        stop()
        return nil
    }

    private func start(sampleRate: Double, events: @escaping FlutterEventSink) throws {
        let session = AVAudioSession.sharedInstance()
        try session.setCategory(.playAndRecord, options: [.defaultToSpeaker, .allowBluetoothHFP])
        try session.setActive(true)

        let engine = AVAudioEngine()
        self.engine = engine
        let converter = try MicrophoneConverter(
            inputFormat: engine.inputNode.outputFormat(forBus: 0),
            sampleRate: sampleRate
        )
        engine.inputNode.installTap(onBus: 0, bufferSize: 4096, format: converter.inputFormat) { buffer, _ in
            guard let chunk = converter.convert(buffer) else { return }
            DispatchQueue.main.async { events(FlutterStandardTypedData(bytes: chunk)) }
        }
        try engine.start()
    }

    private func stop() {
        guard let engine else { return }
        engine.inputNode.removeTap(onBus: 0)
        engine.stop()
        self.engine = nil
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }
}
