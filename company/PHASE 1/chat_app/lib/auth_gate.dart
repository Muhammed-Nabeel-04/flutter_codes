import 'package:chat_app/agent_home.dart';
import 'package:chat_app/cunstomer_home.dart';
import 'package:chat_app/data_model.dart';
import 'package:chat_app/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AuthGate extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authsnap) {

        if (authsnap.hasError){
          return Center(child: Text('Error ${authsnap.error}'),);
        }


        if (authsnap.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = authsnap.data;
        if (user == null) return const LoginScreen();

        //
        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, snap) {
            if (!snap.hasData || !snap.data!.exists) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            final userWho = UserModel.fromMap(snap.data!);
            return userWho.isAgent ? const AgentHome() : const CunstomerHome();
          },
        );
      },
    );
  }
}
