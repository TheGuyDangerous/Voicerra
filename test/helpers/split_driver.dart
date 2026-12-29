import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

import 'app_driver.dart';

const Size phone = Size(412, 915);
const Size upright = Size(834, 1210);
const Size sideways = Size(1210, 834);

Future<void> resize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  await tester.pumpAndSettle();
}

Future<void> pumpSplit(WidgetTester tester, Size size) => pumpScreen(
  tester,
  TabNavigator(
    navigatorKey: GlobalKey(),
    isSelected: true,
    tab: const AppTab(
      label: 'List',
      icon: Icons.list,
      page: SplitListPage(),
      isList: true,
    ),
  ),
  size: size,
);

class SplitListPage extends StatelessWidget {
  const SplitListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SplitPage(
      hint: const Text('Nothing chosen'),
      list: PageFrame(
        title: 'List',
        button: const SizedBox(),
        children: [
          const TextField(key: ValueKey('search')),
          for (int row = 0; row < 40; row++)
            ChosenRow(
              entry: row,
              child: ListTile(
                title: Text('Row $row'),
                onTap: () => openEntry<void>(
                  context,
                  entry: row,
                  builder: (_) => SplitEntryPage(row: row),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SplitEntryPage extends StatelessWidget {
  final int row;

  const SplitEntryPage({super.key, required this.row});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Entry $row',
      button: TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Delete'),
      ),
      children: [
        TextField(key: ValueKey('entry $row')),
        TextButton(
          onPressed: () => openEntry<void>(
            context,
            entry: 'more',
            builder: (_) => const SplitEntryPage(row: 100),
          ),
          child: const Text('More'),
        ),
        const SizedBox(height: 2000),
      ],
    );
  }
}
