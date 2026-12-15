import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:test_app/home_provider.dart';

class BlankScree extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       automaticallyImplyLeading: false,
        backgroundColor: Colors.blueAccent,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: context.read<HomeProvider>().subs, icon: Icon(Icons.remove)),
          Text('${context.watch<HomeProvider>().count}'),
IconButton(onPressed: context.read<HomeProvider>().addd, icon: Icon(Icons.add))        ],
      ),
    );
  }
}