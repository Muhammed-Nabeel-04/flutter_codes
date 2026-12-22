import 'dart:io';

import 'package:campus/Core/Theme/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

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

  Future<void> addProfileDetails(
    BuildContext context,
    String name,
    String? claas,
    String? rollNum,
    String? phone,
    String image,
    String? studentId,
    String? subject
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
        'subject' : subject == null || subject == '' ? null : subject,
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

  
}
