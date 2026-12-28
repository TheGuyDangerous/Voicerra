class Voice {
  final String id;
  final String name;
  final String about;
  final int speaker;
  final String samplePath;

  const Voice({
    required this.id,
    required this.name,
    required this.about,
    this.speaker = 0,
    this.samplePath = '',
  });

  bool get isOwn => samplePath.isNotEmpty;
}
