import 'dart:async';
import 'dart:isolate';

class ModelWorker {
  final SendPort _commands;
  final Future<void> closed;

  const ModelWorker._(this._commands, this.closed);

  static Future<ModelWorker> start<T>(
    void Function(T setup) entryPoint,
    T Function(SendPort replies) setup, {
    required void Function(Object reply) onReply,
  }) async {
    final commands = Completer<SendPort>();
    final closed = Completer<void>();
    final replies = ReceivePort();
    replies.listen((message) {
      if (message is SendPort) {
        commands.complete(message);
      } else if (message != null) {
        onReply(message as Object);
      } else {
        replies.close();
        closed.complete();
        if (commands.isCompleted) return;
        commands.completeError('The engine did not start');
      }
    });
    await Isolate.spawn(
      entryPoint,
      setup(replies.sendPort),
      onExit: replies.sendPort,
    );
    return ModelWorker._(await commands.future, closed.future);
  }

  void send(Object command) => _commands.send(command);
}
