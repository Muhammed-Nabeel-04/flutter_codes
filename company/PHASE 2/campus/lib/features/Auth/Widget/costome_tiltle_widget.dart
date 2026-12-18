import 'package:material_ui/material_ui.dart';

class CostomeTiltleWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  const new({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'titleFont',
            fontWeight: FontWeight.bold,
            fontSize: 40,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        Text(subTitle),
      ],
    );
  }
}
