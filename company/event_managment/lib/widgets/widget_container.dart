import 'package:material_ui/material_ui.dart';

class WidgetContainer extends StatelessWidget {
  final IconData icons;
  final String text;

  const new({super.key, required this.icons, required this.text});


  @override
  Widget build(BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;


    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: isDark ? Colors.black : Colors.grey,
      ),
      child: Row(children: [Icon(icons), SizedBox(width: 10), Text(text)]),
    );
  }
}
