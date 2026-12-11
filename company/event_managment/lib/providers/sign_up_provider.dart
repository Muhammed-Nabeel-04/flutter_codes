import 'package:event_managment/navigation/auth_gate.dart';
import 'package:event_managment/authentication/authentication_repository.dart';
import 'package:event_managment/screens/login_screen.dart';
import 'package:material_ui/material_ui.dart';

class SignUpProvider extends ChangeNotifier {
  TextEditingController mailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  Future<void> signUp(BuildContext context) async {
    final emailAddress = mailController.text.trim();
    final password = passController.text.trim();
    try {
      await AuthenticationRepository().signUp(
        emailAddress: emailAddress,
        password: password,
      );

      if (context.mounted) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => AuthGate()));
      }
    } catch (e) {
      if (!context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Cannot Sign in')));
      }
    }
  }

  void navigateToLogin(BuildContext context) {
    Navigator.pop(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  void dispose() {
    mailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

  bool isLoading = false;
  String? errorMessage;

  Future<bool> googleSignIn() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await AuthenticationRepository().signInWithGoogle();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
