import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class ByLook extends StatelessWidget {
  final Widget calm;
  final Widget studio;

  const ByLook({super.key, required this.calm, required this.studio});

  @override
  Widget build(BuildContext context) {
    return LookScope.of(context).look == Look.calm ? calm : studio;
  }
}
