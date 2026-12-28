import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/settings/licence_text.dart';

class LicenceTextScreen extends StatelessWidget {
  final String name;
  final List<LicenseEntry> licences;

  const LicenceTextScreen({
    super.key,
    required this.name,
    required this.licences,
  });

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: name,
      button: SizedBox(height: HeaderButton.size),
      sliver: SliverList.separated(
        itemCount: licences.length,
        separatorBuilder: (_, _) => const Divider(height: 48),
        itemBuilder: (_, index) => LicenceText(licence: licences[index]),
      ),
      children: const [],
    );
  }
}
