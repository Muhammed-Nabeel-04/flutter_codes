import 'package:event_managment/navigation/bottom_nav.dart';
import 'package:event_managment/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AuthGate extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: ((context, authsnapshot) {
        if (authsnapshot.hasError) {
          return Center(child: Text('Error ${authsnapshot.error}'));
        }
        if (authsnapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final user = authsnapshot.data;
        if (user == null) {
          return const LoginScreen();
        } else {
          return const BottomNav();
        }
      }),
    );
  }
}
