import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/page_header.dart';

class PageFrame extends StatelessWidget {
  final String title;
  final Widget button;
  final List<Widget> children;
  final Widget? sliver;
  final Widget? dock;
  final ScrollController? scroll;

  const PageFrame({
    super.key,
    required this.title,
    required this.button,
    required this.children,
    this.sliver,
    this.dock,
    this.scroll,
  });

  @override
  Widget build(BuildContext context) {
    final look = LookScope.of(context).look;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final edge = EdgeInsets.symmetric(horizontal: look.pageEdge);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            PageHeader(title: title, trailing: button),
            Expanded(
              child: CustomScrollView(
                controller: scroll,
                slivers: [
                  SliverPadding(
                    padding: edge,
                    sliver: SliverList.separated(
                      itemCount: children.length,
                      separatorBuilder: (_, _) => SizedBox(height: look.gap),
                      itemBuilder: (_, index) => children[index],
                    ),
                  ),
                  if (sliver != null)
                    SliverPadding(
                      padding: edge.copyWith(top: look.gap),
                      sliver: sliver,
                    ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: dock == null ? bottomInset + 24 : 24,
                    ),
                  ),
                ],
              ),
            ),
            if (dock != null) SafeArea(top: false, child: dock!),
          ],
        ),
      ),
    );
  }
}
