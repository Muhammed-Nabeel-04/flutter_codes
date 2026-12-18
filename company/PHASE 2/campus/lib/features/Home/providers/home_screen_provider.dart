import 'dart:developer';

import 'package:campus/Core/Theme/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreenProvider extends ChangeNotifier {
  bool isloading = false;
   UserModel? userData;

  Future<void> getUserData() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;
    final uuid = user.uid;
    isloading = true;
    notifyListeners();
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uuid)
          .get();
       if (doc.exists && doc.data() != null){userData = UserModel.fromMap(doc);}

    } catch (e) {
      log('Error while fetching the data $e');
    } finally {
      isloading = false;
      notifyListeners();
    }
  }
}
