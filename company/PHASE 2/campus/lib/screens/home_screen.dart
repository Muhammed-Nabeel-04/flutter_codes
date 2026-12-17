import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  final String role;
  const new({super.key, required this.role});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // @override
  // void initState() {
  //   context.read<AuthenticationProvider>().clearControler();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('home ${widget.role}'),
     actions: [IconButton(onPressed: (){
      context.read<AuthenticationProvider>().signOutProvider(context);

     }, icon: Icon(Icons.logout))],
     ));
  }
}
