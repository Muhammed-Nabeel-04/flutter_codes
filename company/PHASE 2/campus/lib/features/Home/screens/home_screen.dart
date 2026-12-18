import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Home/providers/home_screen_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  final String role;
  const new({super.key, required this.role});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // context.read<AuthenticationProvider>().clearControler();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeScreenProvider>().getUserData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<HomeScreenProvider>();

    return Scaffold(
      appBar: AppBar(
        title: providerWatch.userData?.role == null
            ? CircularProgressIndicator()
            : Text('home ${providerWatch.userData?.role}'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthenticationProvider>().signOutProvider(context);
              providerWatch.userData = null;
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: providerWatch.userData?.userName == null
            ? CircularProgressIndicator()
            : Text('Welcome ${providerWatch.userData?.userName ?? 'user'}', style: TextStyle(fontSize: 30),),
      ),
    );
  }
}
