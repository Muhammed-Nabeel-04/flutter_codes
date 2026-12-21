import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';


class ProfileFillScreenProvider extends ChangeNotifier {
  bool isloadingSubmit = false;
  bool imagePicked = false;
  String? errorMessage;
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
    String image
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
        'image' : image,
        'isProfileFilled' : true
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
