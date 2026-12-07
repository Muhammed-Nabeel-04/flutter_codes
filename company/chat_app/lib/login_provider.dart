import 'package:chat_app/authentication_repository.dart';
import 'package:chat_app/signup_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginProvider extends ChangeNotifier {
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void navigateToSignUp(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => SignUpScreen()),
    );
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
