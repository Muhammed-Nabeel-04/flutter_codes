import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,

        actions: [
          FilledButton(
            onPressed: () => FirebaseAuth.instance.signOut(),
            child: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(child: Text('home')),
    );
  }
}
