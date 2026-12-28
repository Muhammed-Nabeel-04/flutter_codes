import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class DashboardGridModel {
  final String text;
  final String image;
  final Widget? onTap;

  DashboardGridModel({required this.text, required this.image, this.onTap});
}

class ClassModel {
  final String id;
  final String name;
  final String section;
  final String teacherId;
  final String createdAt;

  ClassModel({
    required this.id,
    required this.name,
    required this.section,
    required this.teacherId,
    required this.createdAt,
  });

  factory ClassModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final d = json.data()!;
    return ClassModel(
      id: d['id'],
      name: d['name'],
      section: d['section'],
      teacherId: d['teacherId'],
      createdAt: d['createdAt'],
    );

  
  }

Map<String, dynamic> toMap(){
  return {
    'id' : id,
    'name' : name,
    'section' : section,
    'teacherId' : teacherId,
    'createdAt' : createdAt
  };
  }
}
