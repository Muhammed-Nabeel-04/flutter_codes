import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String role;
  final String username;
  final String photoPath;

  UserModel({
    this.id = '',
    required this.role,
    required this.username,
    required this.photoPath,
  });

  bool get isAgent => role == 'Agent';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'role': role,
      'username': username,
      'photoPath': photoPath,
    };
  }

  factory UserModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final m = json.data()!;
    return UserModel(
      role: m['role'] ?? '',
      username: m['username'] ?? '',
      photoPath: m['photoPath'] ?? '',
    );
  }
}

class SupportChatModel {
  final String id;
  final String customerName;
  final Timestamp? create;
  final String customerId;
  final String status;
  final String subject;

  SupportChatModel({
    required this.id,
    required this.customerName,
    required this.create,
    required this.customerId,
    required this.status,
    required this.subject,
  });

    bool get isResolved => status == 'resolved';


  Map<String, dynamic> toMap() {
    return {
      'username': customerName,
      'create': FieldValue.serverTimestamp(),
      'customerId': customerId,
      'status': status,
      'subject': subject,
    };
  }

  factory SupportChatModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final m = json.data()!;
    return SupportChatModel(
      id: json.id,
      customerName: m['username'] ?? '',
      create: m['create'] as Timestamp?,
      customerId: m['customerId'] ?? '',
      status: m['status'] ?? '',
      subject: m['subject'] ?? '',
    );
  }
}


class ChatModel{

  final String id;
  final String senderId;
  final Timestamp? create;
  final String text;


  ChatModel({
     this.id = '',
    required this.senderId,
    required this.create,
    required this.text,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'create': FieldValue.serverTimestamp(),
      'text': text,
    };
  }

  factory ChatModel.fromMap(DocumentSnapshot<Map<String, dynamic>> json) {
    final m = json.data()!;
    return ChatModel(
      senderId: m['senderId'] ?? '',
      create: m['create'] as Timestamp?,
      text: m['text'] ?? '',
    );
  }

}

String? imagePathinModel;
