import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class UserModel {
  final String id;
  final String email;
  final String role;
  final String? userName;
  final String name;
  final String? claas;
  final String? rollNum;
  final String? phone;
  final String? image;
  final bool isProfileFilled;
  final String? studentId;
  final String? subject;

  UserModel({
    required this.id,
    required this.email,
    required this.role,
    required this.userName,
    required this.name,
    required this.claas,
    required this.rollNum,
    required this.phone,
    required this.image,
    this.isProfileFilled = false,
    required this.studentId,
    required this.subject,
  });

  factory UserModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final d = json.data()!;

    return UserModel(
      id: d['id'],
      email: d['email'],
      role: d['role'],
      userName: d['userName'],
      name: d['name'],
      claas: d['claas'] ?? '',
      rollNum: d['rollNum'] ?? '',
      phone: d['phone'] ?? '',
      image: d['image'] ?? '',
      isProfileFilled: d['isProfileFilled'],
      studentId: d['studentId'] ?? '',
      subject: d['subject'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'role': role,
      'userName': userName,
      'name': name,
      'claas': claas,
      'rollNum': rollNum,
      'phone': phone,
      'image': image,
      'isProfileFilled': isProfileFilled,
      'studentId': studentId,
      'subject': subject,
    };
  }
}

class DashboardGridModel {
  final String text;
  final IconData icon;

  DashboardGridModel({required this.text, required this.icon});
}
