import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

class AsidePage extends StatelessWidget {
  final Widget page;
  final Widget aside;
  final Widget? hint;

  const AsidePage({
    super.key,
    required this.page,
    required this.aside,
    required this.hint,
  });

  static bool hasAside(BuildContext context) =>
      WindowLayout.of(context) == WindowLayout.wide &&
      ModalRoute.of(context) is! EntryRoute;

  @override
  Widget build(BuildContext context) {
    final isWide = hasAside(context);
    final look = LookScope.of(context).look;
    final edge = look.pageEdge;

    return Row(
      children: [
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeRight: isWide,
            child: page,
          ),
        ),
        if (isWide) const VerticalDivider(),
        if (isWide)
          SizedBox(
            width: WindowLayout.listWidthOf(context),
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              body: SafeArea(
                child:
                    hint ??
                    SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        edge,
                        look.pageTop,
                        edge,
                        24,
                      ),
                      child: aside,
                    ),
              ),
            ),
          ),
      ],
    );
  }
}
