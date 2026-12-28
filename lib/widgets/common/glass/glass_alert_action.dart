class GlassAlertAction<T> {
  final T value;
  final String title;
  final bool isCancel;
  final bool isDestructive;

  const GlassAlertAction({
    required this.value,
    required this.title,
    this.isCancel = false,
    this.isDestructive = false,
  });

  Map<String, Object?> get look => {
    'title': title,
    'isCancel': isCancel,
    'isDestructive': isDestructive,
  };
}
