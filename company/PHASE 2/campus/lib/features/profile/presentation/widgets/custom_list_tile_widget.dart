import 'package:material_ui/material_ui.dart';

class CustomListTileWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;

  const new({
    super.key, required this.title, required this.icon, required this.onTap
   
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
            tileColor: Colors.teal.shade50,
            shape: RoundedRectangleBorder(
              side: BorderSide.none,
              borderRadius: BorderRadiusGeometry.circular(30),
            ),
            leading: Icon(icon),
            title: Text(title),
            onTap:(){onTap?.call(); Navigator.pop(context);} ,
          );
  }
}
