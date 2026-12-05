
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:test_app/home_provider.dart';
import 'package:test_app/widget_textfield.dart';

class HomeScren extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScren> createState() => _HomeScrenState();
}

class _HomeScrenState extends State<HomeScren> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(padding: EdgeInsetsGeometry.all(16),
      child: Column(
        children: [
          WidgetTextfield(label: 'Email', enterWhat: 'Enter Email', iconleft: Icon(Icons.media_bluetooth_off),iconright: Icon(Icons.ac_unit),),
          WidgetTextfield(label: 'password', enterWhat: 'Enter password',iconleft: Icon(Icons.type_specimen), iconright: Icon(Icons.baby_changing_station),),

          ElevatedButton(onPressed: (){
            context.read<HomeProvider>().nextPage(context);
          }, child: Text('Login'))
        ],
      ),
      )
    );
  }
}