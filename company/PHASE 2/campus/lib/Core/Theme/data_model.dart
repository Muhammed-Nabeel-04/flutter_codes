import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String role;
  final String userName;

  UserModel({
    required this.id,
    required this.email,
    required this.role,
    required this.userName,
  });

  factory UserModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final d = json.data()!;

    return UserModel(
      id: d['id'] ?? '',
      email: d['email'] ?? '',
      role: d['role'] ?? '',
      userName: d['userName'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'email': email, 'role': role, 'userName': userName};
  }


}


