import 'package:campus/features/Auth/Services/auth_gate.dart';
import 'package:campus/features/Auth/Services/authentication_repository.dart';
import 'package:material_ui/material_ui.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool isloading = false;
  String? errorMessage;

  Future<void> signUp(
    BuildContext context,
    String email,
    String password,
    String confirmPass,
    String username,
    String role,
  ) async {
    isloading = true;
    notifyListeners();

    try {
      await AuthenticationRepository().signUp(
        emailAddress: email,
        password: password,
        role: role,
        userName: username,
      );
      if (context.mounted) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => AuthGate()));
      }
    } catch (e) {
      errorMessage = e.toString();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Cannot signUp')));
      }
    } finally {
      isloading = false;
    }
  }
}
