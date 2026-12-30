import 'package:sqflite/sqflite.dart';

Future<void> createTexts(Database db) async {
  await db.execute('''
CREATE TABLE texts (
  id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  opening TEXT NOT NULL,
  language TEXT NOT NULL,
  length INTEGER NOT NULL
)
''');
  await db.execute('''
CREATE TABLE pieces (
  text INTEGER NOT NULL,
  number INTEGER NOT NULL,
  words TEXT NOT NULL,
  started INTEGER NOT NULL,
  ended INTEGER NOT NULL,
  language TEXT NOT NULL,
  PRIMARY KEY (text, number)
)
''');
}

Future<void> addPlaces(Database db) async {
  await db.execute(
    "ALTER TABLE texts ADD COLUMN place TEXT NOT NULL DEFAULT 'latest'",
  );
}

Future<void> createTranslations(Database db) async {
  await db.execute('''
CREATE TABLE translations (
  text INTEGER NOT NULL,
  language TEXT NOT NULL,
  number INTEGER NOT NULL,
  original TEXT NOT NULL,
  words TEXT NOT NULL,
  PRIMARY KEY (text, language, number)
)
''');
}
