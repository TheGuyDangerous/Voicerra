import 'package:voicerra/models/spoken_languages.dart';

String spokenNames(List<String> codes) =>
    codes.map((code) => languageOf(code).name).join(', ');
