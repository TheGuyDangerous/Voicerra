import 'package:material_ui/material_ui.dart';

Future<T?> showSheetDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  required WidgetBuilder footerBuilder,
  Color? color,
  double elevation = 8,
  double cornerRadius = 15,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    elevation: elevation,
    backgroundColor: color,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(cornerRadius)),
    ),
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [builder(context), footerBuilder(context)],
        ),
      ),
    ),
  );
}
