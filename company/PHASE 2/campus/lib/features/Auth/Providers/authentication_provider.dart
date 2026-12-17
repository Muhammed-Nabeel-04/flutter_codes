import 'package:campus/features/Auth/Services/auth_gate.dart';
import 'package:campus/features/Auth/Services/authentication_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AuthenticationProvider extends ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController forgetPasswController = TextEditingController();
  String groupValue = 'student';

  // void clearText(){

  // }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    forgetPasswController.dispose();
    super.dispose();
  }

  void clearControler() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    usernameController.clear();
    forgetPasswController.clear();
    notifyListeners();
  }

  void roleTile(String? value) {
    groupValue = value!;
    notifyListeners();
  }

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
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => AuthGate()),
        );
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

  Future<void> login(
    BuildContext context,

    String email,
    String password,
  ) async {
    try {
      await AuthenticationRepository().login(
        emailAddress: email,
        password: password,
      );

      if (!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AuthGate()),
      );
    } catch (e) {
      errorMessage = e.toString();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Cannot Login')));
      }
    }
  }

  Future<void> forgetPassword(BuildContext context) async {
    try {
      await AuthenticationRepository().resetPassword(
        forgetPasswController.text.trim(),
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Password reset mail send')));
      clearControler();
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message ?? 'an error occured';
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMessage.toString())));
    } catch (e) {
      errorMessage = e.toString();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Cannot submit')));
    }
  }

  Future<void> googleLogin(BuildContext context, String role)async {
    try {
    //  final user = 
     await AuthenticationRepository().signInWithGoogle(role);
      // if(user == null) return;

      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Login Success')));
          Navigator.push(context, MaterialPageRoute(builder: (_)=> AuthGate()));
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login Failes ${e.toString()}')));
    }
  }

  Future<void> signOutProvider(BuildContext context) async{
    try {
      await AuthenticationRepository().signOut();
    } on Exception catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error $e")));
    }
  }
}
