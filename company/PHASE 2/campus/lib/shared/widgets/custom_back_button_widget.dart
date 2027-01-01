import 'package:material_ui/material_ui.dart';

class CustomeBackButtonWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          shape: CircleBorder(),
          padding: EdgeInsets.all(0),
          // backgroundColor: Colors.white,
        ),
        onPressed: () {
          Navigator.pop(context);
        },
        child: Icon(
          Icons.arrow_back,
          size: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white
        ),
      ),
    );
  }
}
