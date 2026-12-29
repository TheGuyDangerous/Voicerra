import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';

class PageList extends StatelessWidget {
  final List<Widget> children;
  final Widget? sliver;
  final ScrollController? scroll;
  final EdgeInsets sides;
  final bool hasDock;

  const PageList({
    super.key,
    required this.children,
    required this.sliver,
    required this.scroll,
    required this.sides,
    required this.hasDock,
  });

  @override
  Widget build(BuildContext context) {
    final look = LookScope.of(context).look;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final edge = sides + EdgeInsets.symmetric(horizontal: look.pageEdge);

    return CustomScrollView(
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
          child: SizedBox(height: hasDock ? 24 : bottomInset + 24),
        ),
      ],
    );
  }
}
