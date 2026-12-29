import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/settings/person_row.dart';

class ContributorsSheet extends StatelessWidget {
  const ContributorsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppSheet(
      title: 'Contributors',
      subtitle: 'The people behind Voicerra',
      children: [
        PersonRow(
          name: 'Sannidhya Dubey',
          role: 'Lead Dev & App Design',
          url: 'https://www.linkedin.com/in/sannidhyadubey',
        ),
        PersonRow(
          name: 'Bishal Roy',
          role: 'Lead Designer',
          url: 'https://www.linkedin.com/in/roy15',
        ),
        SectionTitle(text: 'Honorary mentions'),
        PersonRow(
          name: 'Chandan Gowda',
          role: 'One record button and the app lock',
          url: 'https://github.com/chandansgowda',
        ),
        PersonRow(
          name: 'Mufeeda Patel',
          role: 'Readme and its pictures',
          url: 'https://github.com/mufida1018',
        ),
      ],
    );
  }
}
