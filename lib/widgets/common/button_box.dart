import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class ButtonBox extends StatelessWidget {
  static const double _width = 360;

  final Widget child;

  const ButtonBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 600;
    final isCalm = LookScope.of(context).look == Look.calm;
    final isOnPage = ModalRoute.of(context) is PageRoute;

    return Align(
      alignment: isCalm && isOnPage ? Alignment.centerLeft : Alignment.center,
      heightFactor: 1,
      child: SizedBox(width: isNarrow ? double.infinity : _width, child: child),
    );
  }
}
