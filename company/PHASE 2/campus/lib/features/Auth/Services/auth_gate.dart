import 'package:campus/data_model.dart';
import 'package:campus/screens/home_screen.dart';
import 'package:campus/features/Auth/Screens/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AuthGate extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnap) {
        if (authSnap.hasError) {
          return Center(child: Text('Error ${authSnap.error}'));
        }
        if (authSnap.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        final user = authSnap.data;
        if (user == null) return LoginScreen();

        // return HomeScreen(role: 'student',);

        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, snapShot) {
            if (!snapShot.hasData || !snapShot.data!.exists) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            final useWho = UserModel.fromMap(snapShot.data!);
            if (useWho.role == 'student') {
              return HomeScreen(role: 'student');
            }
            if (useWho.role == 'parent') {
             return HomeScreen(role: 'parent');
            }
            return HomeScreen(role: 'teacher');
          },
        );
      },
    );
  }
}
