import 'package:attendance_check_in/widgets/map_widget.dart';
import 'package:material_ui/material_ui.dart';

class FullMapScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Location',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: MapWidget(intractive: true,),
    );
  }
}