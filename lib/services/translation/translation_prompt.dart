const Map<String, String> _chinese = {
  'Chinese': '中文',
  'Traditional Chinese': '繁体中文',
};

String translationPrompt(String text, {required String language}) {
  final chinese = _chinese[language];
  final task = chinese == null
      ? 'Translate the following text into $language. Note that you should '
            'only output the translated result without any additional '
            'explanation:'
      : '将以下文本翻译为$chinese，注意只需要输出翻译后的结果，不要额外解释：';
  final words = text.replaceAll('<｜', '< ｜').trim();
  return '<｜hy_begin▁of▁sentence｜><｜hy_User｜>$task\n\n'
      '$words<｜hy_Assistant｜>';
}
