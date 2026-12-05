import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class WidgetTextfield extends StatelessWidget {
  final String label ;
  final String enterWhat;
  final Icon iconleft;
    final Icon iconright;


  const new({super.key,
  required this.label,
  required this.enterWhat,
  required this.iconleft,
  required this.iconright
  });

  @override
  Widget build(BuildContext context) {
    return Material(child: TextFormField(
      
      decoration: InputDecoration(
        prefixIcon: iconleft,
        suffixIcon: iconright,
        
        

        label: Text(label),
        hintText: enterWhat
      ),
    ));
  }
}
