import 'package:material_ui/material_ui.dart';

class CustomButtonWidget extends StatelessWidget {
  final String? text;
  final VoidCallback onPressed;

  const new({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Theme.of(context).colorScheme.secondary,
        ),
        onPressed: text == null ? null : onPressed,
        child: text == null
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 3),
              )
            : Text(
                text!,
                style: TextStyle(
                  // fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
