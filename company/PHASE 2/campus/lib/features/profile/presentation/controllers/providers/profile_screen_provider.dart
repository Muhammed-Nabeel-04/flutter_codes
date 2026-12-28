import 'dart:developer';
import 'dart:io';

import 'package:campus/features/Auth/data/models/user_model.dart';
import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileFillScreenProvider extends ChangeNotifier {
  TextEditingController mailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController rollController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController studentIdController = TextEditingController();
  TextEditingController subjectController = TextEditingController();

  bool isloading = false;
  bool isloadingSubmit = false;
  bool imagePicked = false;
  String? errorMessage;
  File? imagePath;
  String? path;
  UserModel? userCurrentData;
  int selectedOption = 0;
  List<String> groupValue = ['student', 'parent'];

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
      path = picked.path;
      imagePicked = true;
      notifyListeners();
    }
  }

  void clearProfileImage() {
    imagePath = null;
    imagePicked = false;
    notifyListeners();
  }

  Future<void> getProfileDetails(BuildContext context) async {
    User? user = FirebaseAuth.instance.currentUser;
    final uuid = user!.uid;
    try {
      isloading = true;
      notifyListeners();
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uuid)
          .get();
      userCurrentData = UserModel.fromMap(doc);
      mailController.text = userCurrentData!.email;
      nameController.text = userCurrentData!.name;
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isloading = false;
      notifyListeners();
    }
  }

  void manageTextfield(UserModel? userData, String? fromWhichScreen) {
    userCurrentData = userData;

    mailController.text = userCurrentData!.email;
    nameController.text = userCurrentData!.name;

    if (fromWhichScreen == 'home') {
      if (userCurrentData!.rollNum != null) {
        rollController.text = userCurrentData!.rollNum!;
      }
      if (userCurrentData!.phone != null) {
        phoneController.text = userCurrentData!.phone!;
      }
      if (userCurrentData!.claas != null) {
        classController.text = userCurrentData!.claas!;
      }
      if (userCurrentData!.studentId != null) {
        studentIdController.text = userCurrentData!.studentId!;
      }
      if (userCurrentData!.subject != null) {
        subjectController.text = userCurrentData!.subject!;
      }
      if (userCurrentData!.image != null) {
        imagePath = File(userCurrentData!.image!);
        path = userCurrentData!.image;
        imagePicked = true;
      }
    }
  }

  Future<void> addProfileDetails(
    BuildContext context,
    String name,
    String? claas,
    String? rollNum,
    String? phone,
    String image,
    String? studentId,
    String? subject,
    // String role
  ) async {
    User? user = FirebaseAuth.instance.currentUser;
    final uuid = user!.uid;

    try {
      isloadingSubmit = true;
      notifyListeners();
      await FirebaseFirestore.instance.collection('users').doc(uuid).update({
        'name': name,
        'claas': claas == null || claas == '' ? null : claas,
        'rollNum': rollNum == null || rollNum == '' ? null : rollNum,
        'phone': phone == null || phone == '' ? null : phone,
        'image': image,
        'studentId': studentId == null || studentId == '' ? null : studentId,
        'subject': subject == null || subject == '' ? null : subject,
        'isProfileFilled': true,
        // 'role' : role
      });
    } catch (e) {
      errorMessage = e.toString();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isloadingSubmit = false;
      clearControler();
      notifyListeners();
    }
  }

  void roleTile(int value) {
    selectedOption = value;
    notifyListeners();
  }

  void clearControler() {
    nameController.clear();
    classController.clear();
    rollController.clear();
    phoneController.clear();
    studentIdController.clear();
    subjectController.clear();
    imagePath = null;
    path = null;
    imagePicked = false;
    userCurrentData = null;
    errorMessage = null;
    selectedOption = 0;
    notifyListeners();
  }

  Future<void> showLogoutDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('LogOut'),
          content: Text('Are you sure you want to logOut?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                Navigator.pop(context);
                context.read<AuthenticationProvider>().signOutProvider(context);
                context.read<HomeScreenProvider>().userData = null;
                context.read<HomeScreenProvider>().clear();
                if (context.read<AuthenticationProvider>().userLogind ==
                    false) {
                  context.read<AuthenticationProvider>().numOfPages = 0;
                }

                // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> AuthGate()));
              },
              child: Text(
                'logOut',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
