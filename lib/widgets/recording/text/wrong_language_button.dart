import 'package:material_ui/material_ui.dart';

class WrongLanguageButton extends StatelessWidget {
  final VoidCallback onTap;

  const WrongLanguageButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        child: const Text('Wrong language ? Write it again'),
      ),
    );
  }
}
