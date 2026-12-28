import 'package:flutter/widgets.dart';
import 'package:voicerra/models/model_file.dart';

class PhoneModel {
  final String id;
  final String name;
  final IconData icon;
  final String use;
  final String about;
  final String purpose;
  final List<ModelFile> files;

  const PhoneModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.use,
    required this.about,
    required this.purpose,
    required this.files,
  });

  int get bytes => files.fold(0, (sum, file) => sum + file.bytes);
}
