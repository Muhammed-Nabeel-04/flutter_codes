import 'dart:developer';

import 'package:campus/features/Auth/data/models/user_model.dart';
import 'package:campus/features/Home/data/datasources/home_local_data.dart';
import 'package:campus/features/Home/data/models/model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreenProvider extends ChangeNotifier {
  bool isloading = false;
  UserModel? userData;
  String? errorMessage;

  Future<void> getUserData(BuildContext context) async {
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
      if (doc.exists && doc.data() != null) {
        userData = UserModel.fromMap(doc);
      }
    } catch (e) {
      log('Error while fetching the data $e');
      errorMessage = e.toString();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isloading = false;
      notifyListeners();
    }
  }

  int currentIdx = 0;
  void bottomNav(int value) {
    currentIdx = value;
    notifyListeners();
  }

  void clear() {
    isloading = false;
    userData = null;
    currentIdx = 0;
    notifyListeners();
  }

  List<DashboardGridModel> mainList = [];

  void selectRole(String role) {
    if (role == 'student') {
      mainList = HomeLocalData().student;
    } else if (role == 'teacher') {
      mainList = HomeLocalData().teacher;
    } else if (role == 'parent') {
      mainList = HomeLocalData().parent;
    }
    notifyListeners();
  }

  String greetings() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
}
