import 'dart:developer';

import 'package:campus/Core/Theme/data_model.dart';
import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Screens/login_screen.dart';
import 'package:campus/features/Auth/Services/auth_gate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
      if (doc.exists && doc.data() != null) {
        userData = UserModel.fromMap(doc);
      }
    } catch (e) {
      log('Error while fetching the data $e');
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

  List<DashboardGridModel> parent = [
    DashboardGridModel(text: 'Child Progress', icon: Icons.trending_up),
    DashboardGridModel(text: 'Announcements', icon: Icons.campaign),
  ];
  List<DashboardGridModel> teacher = [
    DashboardGridModel(text: 'Attendance', icon: Icons.event_available),
    DashboardGridModel(text: 'Assignments', icon: Icons.assignment_ind),
    DashboardGridModel(text: 'Marks', icon: Icons.star),
  ];
  List<DashboardGridModel> student = [
    DashboardGridModel(text: 'Timetable', icon: Icons.date_range),
    DashboardGridModel(
      text: 'Assignments',
      icon: Icons.assignment_ind_outlined,
    ),
    DashboardGridModel(text: 'Marks', icon: Icons.star),
  ];

  List<DashboardGridModel> mainList = [];

  void selectRole(String role) {
    if (role == 'student') {
      mainList = student;
    } else if (role == 'teacher') {
      mainList = teacher;
    } else if (role == 'parent') {
      mainList = parent;
    }
  }


}
