import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String role;
  final String userName;
  final String? name;
  final String? claas;
  final String? rollNum;
  final String? phone;
  final String? image;
  final bool isProfileFilled;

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
     this.isProfileFilled = false
  });

  factory UserModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final d = json.data()!;

    return UserModel(
      id: d['id'] ?? '',
      email: d['email'] ?? '',
      role: d['role'] ?? '',
      userName: d['userName'] ?? '',
      name: d['name'] ?? '',
      claas: d['claas'] ?? '',
      rollNum: d['rollNum'] ?? '',
      phone: d['phone'] ?? '',
      image: d['image'] ?? '',
      isProfileFilled: d['isProfileFilled']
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
      'image' : image,
      'isProfileFilled' : isProfileFilled
    };
  }
}
