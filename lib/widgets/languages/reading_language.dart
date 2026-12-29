import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/models/translation_model.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/split/show_panel.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

const SpokenLanguage asSpoken = SpokenLanguage(
  '',
  'As spoken',
  'No translation',
);

Future<SpokenLanguage?> pickReadingLanguage(
  BuildContext context, {
  required String subtitle,
  required SpokenLanguage? selected,
  List<SpokenLanguage> first = const [],
}) {
  final isCalm = LookScope.of(context).look == Look.calm;
  final top = {asSpoken, ...first};
  final indian = {...indianLanguages}.difference(top);
  final others = {...translationLanguages}.difference({...top, ...indian});

  return showPanel<SpokenLanguage>(
    context,
    LanguageSheet(
      title: isCalm ? 'Write it in' : 'You read',
      subtitle: subtitle,
      languages: top.toList(),
      groups: {
        'Indian languages': indian.toList(),
        'Other languages': others.toList(),
      },
      selected: selected ?? asSpoken,
    ),
    entry: 'reading language',
  );
}

Future<void> chooseLiveLanguage(
  BuildContext context,
  LiveTranslation live,
) async {
  final next = await pickReadingLanguage(
    context,
    subtitle: 'Every text you open is turned into this language, offline.',
    selected: live.language,
    first: [?live.language],
  );
  if (next == null || next == live.language) return;
  if (next == asSpoken) return live.choose(null);
  if (!context.mounted) return;
  if (await askForModel(context, translationModel, live.downloads)) {
    await live.choose(next);
  }
}
