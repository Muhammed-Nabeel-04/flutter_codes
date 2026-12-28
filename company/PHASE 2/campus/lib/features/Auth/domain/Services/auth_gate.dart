import 'package:campus/features/Auth/data/models/user_model.dart';
import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/features/Home/presentation/widgets/navigation_widget.dart';
import 'package:campus/features/profile/presentation/screens/profile_fill_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
          return Scaffold(body: Center(child: Text('Error ${authSnap.error}')));
        }
        if (authSnap.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final user = authSnap.data;
        if (user == null) {
          return context.watch<AuthenticationProvider>().authPages[context
              .watch<AuthenticationProvider>()
              .numOfPages];

          // return LoginScreen();
        }

        // return HomeScreen(role: 'student',);

        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, snapShot) {
            if (snapShot.hasError) {
              return Scaffold(
                body: Center(child: Text('Error ${snapShot.error}')),
              );
            }
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }

            if (!snapShot.hasData || !snapShot.data!.exists) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            final useWho = UserModel.fromMap(snapShot.data!);
            if (useWho.role == 'student' && useWho.isProfileFilled) {
              return NavigationWidget(role: 'student');
            } else if (useWho.role == 'student' && !useWho.isProfileFilled) {
              return ProfileFillScreen(fromWhichScreen: 'auth',);
            }
            if (useWho.role == 'parent' && useWho.isProfileFilled) {
              return NavigationWidget(role: 'parent');
            } else if (useWho.role == 'parent' && !useWho.isProfileFilled) {
              return ProfileFillScreen(fromWhichScreen: 'auth',);
            }
            return useWho.role == 'teacher' && useWho.isProfileFilled
                ? NavigationWidget(role: 'teacher')
                : ProfileFillScreen(fromWhichScreen: 'auth',);
          },
        );
      },
    );
  }
}
