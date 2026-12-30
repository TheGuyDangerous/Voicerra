import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:crypto/crypto.dart';
import 'package:hooks/hooks.dart';

import 'tiny_asr_files.dart';

const String _release =
    'https://github.com/TheGuyDangerous/Voicerra/releases/download/tinyasr-1';

Future<void> main(List<String> arguments) async {
  await build(arguments, (input, output) async {
    if (!input.config.buildCodeAssets) return;
    final name = tinyAsrFile(input.config.code);
    final digest = tinyAsrFiles[name];
    if (name == null || digest == null) return;
    final file = File.fromUri(
      input.outputDirectoryShared.resolve(
        'tinyasr/$digest/libtinyasr.${name.split('.').last}',
      ),
    );
    if (!file.existsSync()) await _load('$_release/$name', file, digest);
    output.assets.code.add(
      CodeAsset(
        package: input.packageName,
        name: 'tinyasr',
        linkMode: DynamicLoadingBundled(),
        file: file.uri,
      ),
    );
  });
}

Future<void> _load(String url, File file, String digest) async {
  final client = HttpClient();
  try {
    final answer = await (await client.getUrl(Uri.parse(url))).close();
    final bytes = [await for (final part in answer) ...part];
    if ('${sha256.convert(bytes)}' != digest) {
      throw StateError('$url is not the expected file');
    }
    await file.parent.create(recursive: true);
    final part = File('${file.path}.$pid');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(file.path);
  } finally {
    client.close();
  }
}
