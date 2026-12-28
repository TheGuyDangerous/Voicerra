import 'package:llamadart/llamadart.dart';
import 'package:voicerra/services/translation/translation_prompt.dart';

class LoadedTranslator {
  static const ModelParams _loading = ModelParams(contextSize: 2048);
  static const GenerationParams _writing = GenerationParams(
    maxTokens: 1200,
    temp: 0,
    topK: 1,
    topP: 1,
    penalty: 1.05,
  );

  final LlamaEngine _engine;

  const LoadedTranslator._(this._engine);

  static Future<LoadedTranslator> load(String path) =>
      _open(path).onError<LlamaException>((_, _) => _open(path));

  static Future<LoadedTranslator> _open(String path) async {
    final model = LlamaModel(ModelSource.path(path));
    return LoadedTranslator._(await LlamaEngine.load(model, params: _loading));
  }

  Future<String> translate(String text, {required String language}) async {
    final prompt = translationPrompt(text, language: language);
    return (await _engine.generate(prompt, params: _writing).join()).trim();
  }

  void stop() => _engine.cancelGeneration();

  Future<void> close() => _engine.dispose();
}
