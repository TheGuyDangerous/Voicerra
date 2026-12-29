import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/common/page_list.dart';

class PageFrame extends StatelessWidget {
  static const double readableWidth = 640;

  final String title;
  final Widget button;
  final List<Widget> children;
  final Widget? sliver;
  final Widget? dock;
  final ScrollController? scroll;
  final double mostWidth;

  const PageFrame({
    super.key,
    required this.title,
    required this.button,
    required this.children,
    this.sliver,
    this.dock,
    this.scroll,
    this.mostWidth = readableWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, space) {
            final side = max(0.0, (space.maxWidth - mostWidth) / 2);
            final sides = EdgeInsets.symmetric(horizontal: side);

            return Column(
              children: [
                Padding(
                  padding: sides,
                  child: PageHeader(title: title, trailing: button),
                ),
                Expanded(
                  child: PageList(
                    sides: sides,
                    scroll: scroll,
                    sliver: sliver,
                    hasDock: dock != null,
                    children: children,
                  ),
                ),
                if (dock != null)
                  SafeArea(
                    top: false,
                    child: Padding(padding: sides, child: dock),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
