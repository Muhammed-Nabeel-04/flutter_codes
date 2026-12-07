import 'dart:io';

import 'package:chat_app/auth_gate.dart';
import 'package:chat_app/authentication_repository.dart';
import 'package:chat_app/data_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class SignUpProvider extends ChangeNotifier {
  String radioValue = 'Customer';

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController usenameController = TextEditingController();

  Future<void> imagePcker() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      imagePathinModel = picked.path;
      notifyListeners();
    }
  }

  Future<void> signInFunc(BuildContext context) async {
    if (imagePathinModel == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Please select image')));
      return;
    }

    final email = emailController.text.trim();
    final passOne = passwordController.text.trim();
    final role = radioValue;
    final username = usenameController.text.trim();

    try {
      await AuthenticationRepository().signUp(
        emailAddress: email,
        password: passOne,
        username: username,
        role: role,
        image: File(imagePathinModel!),
      );

      if (!context.mounted) return;
      reset();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const AuthGate()),
        (route) => false,
      );

    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Cannot sign in $e')));
    }
  }


  void reset(){
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    usenameController.clear();
    imagePathinModel = null;
    radioValue = 'Customer';
    notifyListeners();
  }
}
