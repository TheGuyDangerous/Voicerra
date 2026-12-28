class ModelFile {
  final String name;
  final String url;
  final int bytes;
  final String sha256;

  const ModelFile({
    required this.name,
    required this.url,
    required this.bytes,
    required this.sha256,
  });
}
