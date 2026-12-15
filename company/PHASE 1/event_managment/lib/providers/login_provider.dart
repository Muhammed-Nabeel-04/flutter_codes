import 'package:event_managment/navigation/auth_gate.dart';
import 'package:event_managment/authentication/authentication_repository.dart';
import 'package:event_managment/screens/signup_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginProvider extends ChangeNotifier {
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void navigateToSignUp(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen()));
    notifyListeners();
  }

  Future<void> loginFunc(BuildContext context) async {
    final email = mailController.text.trim();
    final pass = passwordController.text.trim();

    try {
      await AuthenticationRepository().login(
        emailAddress: email,
        password: pass,
      );
      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AuthGate()),
      );
      reset();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot sign in :${e.toString()}')),
      );
    }
  }

  void reset() {
    mailController.clear();
    passwordController.clear();
    notifyListeners();
  }
}
