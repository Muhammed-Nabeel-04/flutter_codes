import 'dart:developer';
import 'dart:io';

import 'package:campus/features/Auth/presentation/Screens/login_screen.dart';
import 'package:campus/features/Auth/presentation/Screens/signup_screen.dart';
import 'package:campus/features/Auth/domain/Services/auth_gate.dart';
import 'package:campus/features/Auth/domain/repositories/authentication_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class AuthenticationProvider extends ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController forgetPasswController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController rollController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController studentIdController = TextEditingController();
  TextEditingController subjectController = TextEditingController();

  List<String> groupValue = ['student', 'parent', 'teacher'];
  bool show = false;
  int selectedOption = 0;
  bool userLogind = false;

  void chnageEye() {
    show = !show;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    nameController.dispose();
    classController.dispose();
    phoneController.dispose();
    rollController.dispose();
    studentIdController.dispose();
    forgetPasswController.dispose();
    subjectController.dispose();
    super.dispose();
  }

  void clearControler() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    usernameController.clear();
    nameController.clear();
    classController.clear();
    rollController.clear();
    phoneController.clear();
    studentIdController.clear();
    forgetPasswController.clear();
    subjectController.clear();
    show = false;
    imagePath = null;
    path = null;
    imagePicked = false;
    selectedOption = 0;
    errorMessage = null;
    notifyListeners();
  }

  void roleTile(int value) {
    selectedOption = value;
    notifyListeners();
  }

  bool loginIsloading = false;
  bool googleIsloading = false;
  bool forgetPassloading = false;

  String? errorMessage;

  Future<void> signUp(
    BuildContext context,
    String email,
    String password,
    // String confirmPass,
    String? username,
    String role,
    String name,
    String? claas,
    String? rollNum,
    String? phone,
    String? image,
    String? studentId,
    bool isProfileFilled,
    String? subject,
  ) async {
    loginIsloading = true;
    notifyListeners();

    try {
      await AuthenticationRepository().signUp(
        emailAddress: email,
        password: password,
        role: role,
        userName: username == null || username == '' ? null : username,
        name: name,
        claas: claas == null || claas == '' ? null : claas,
        rollNum: rollNum == null || rollNum == '' ? null : rollNum,
        phone: phone == null || phone == '' ? null : phone,
        image: image == null || image == '' ? null : image,
        studentId: studentId == null || studentId == '' ? null : studentId,
        isProfileFilled: isProfileFilled,
        subject: subject == null || subject == '' ? null : subject,
       
      );
      // if (context.mounted) {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (_) => AuthGate()),
      //   );
      // }
      userLogind = true;
    } catch (e) {
      userLogind = false;
      errorMessage = e.toString();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString(), textAlign: TextAlign.center,)));
      }
    } finally {
      loginIsloading = false;
      show = false;

      notifyListeners();
    }
  }

  Future<void> login(
    BuildContext context,

    String email,
    String password,
  ) async {
    try {
      loginIsloading = true;
      notifyListeners();

      await AuthenticationRepository().login(
        emailAddress: email,
        password: password,
      );

      // if (!context.mounted) return;
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (_) => AuthGate()),
      // );
      userLogind = true;
    } catch (e) {
      userLogind = false;
      errorMessage = e.toString();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Cannot Login')));
      }
    } finally {
      loginIsloading = false;
      show = false;
      notifyListeners();
    }
  }

  Future<void> forgetPassword(BuildContext context) async {
    try {
      forgetPassloading = true;
      notifyListeners();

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
    } finally {
      forgetPassloading = false;
      notifyListeners();
    }
  }

  Future<void> googleLogin(BuildContext context, String? role) async {
    try {
      googleIsloading = true;
      notifyListeners();
      //  final user =
      await AuthenticationRepository().signInWithGoogle(role);
      // if(user == null) return;

      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Login Success')));
      Navigator.push(context, MaterialPageRoute(builder: (_) => AuthGate()));
      userLogind = true;
    } catch (e) {
      userLogind = false;
      errorMessage = e.toString();
      notifyListeners();
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login Failes ${e.toString()}')));
      
    } finally {
      googleIsloading = false;
    }
  }

  Future<void> signOutProvider(BuildContext context) async {
    try {
      await AuthenticationRepository().signOut();
      userLogind = false;
    } catch (e) {
      userLogind = true;
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error $e")));
    }
  }

  // this function switch between the login page and signup page
  int numOfPages = 0;
  final List<dynamic> authPages = [LoginScreen(), SignupScreen()];
  void authPageNow() {
    numOfPages == 0 ? numOfPages = 1 : numOfPages = 0;
    notifyListeners();
  }

  // profile.................................

  bool isloadingSubmit = false;
  bool imagePicked = false;
  File? imagePath;
  String? path;

  Future<void> imagePicker() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      path = picked.path;
      imagePath = File(picked.path);
      imagePicked = true;
      debugPrint(imagePath.toString());
      notifyListeners();
    }
  }

  Future<void> selfieImagePicker() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
      imageQuality: 70,
      maxWidth: 800,
    );

    if (picked != null) {
      imagePath = File(picked.path);
      imagePicked = true;
      path = picked.path;
      notifyListeners();
    }
  }

  void clearProfileImage() {
    imagePath = null;
    imagePicked = false;
    notifyListeners();
  }

  Future<void> addProfileDetails(
    BuildContext context,
    String name,
    String claas,
    String rollNum,
    String phone,
    String image,
  ) async {
    User? user = FirebaseAuth.instance.currentUser;
    final uuid = user!.uid;

    try {
      isloadingSubmit = true;
      await FirebaseFirestore.instance.collection('users').doc(uuid).update({
        'name': name,
        'claas': claas,
        'rollNum': rollNum,
        'phone': phone,
        'image': image,
        'isProfileFilled': true,
      });
    } catch (e) {
      errorMessage = e.toString();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  // void saveImage(){
  //   final path = imagePath
  // }
}
