class TranslationStop {
  bool isStopped = false;
  void Function()? onStop;

  void stop() {
    if (isStopped) return;
    isStopped = true;
    onStop?.call();
  }
}
