import 'dart:io';

import 'package:chat_app/chat_screen.dart';
import 'package:chat_app/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AgentHome extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text(
          'Agent Screen',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('support_chats')
            .where('status', isEqualTo: 'open')
            .snapshots(),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text('error ${snap.error}'));
          }
          if (!snap.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs.map(SupportChatModel.fromMap).toList()
            ..sort((a, b) {
              // final ta = a['createdAt'] as Timestamp?;
              // final tb = b['createdAt'] as Timestamp?;
              if (a.create == null) return -1;
              if (b.create == null) return 1;

              return b.create!.compareTo(a.create!);
            });
          if (docs.isEmpty) {
            return const Center(child: Text('No open chats'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final oneUser = docs[i];
              // final name = (d['costomerName'] ?? '') as String;
              return ListTile(
                leading: CircleAvatar(
                  // foregroundImage: FileImage(File()),
                  child: Text(
                    oneUser.customerName.isNotEmpty
                        ? oneUser.customerName[0].toUpperCase()
                        : '?',
                  ),
                ),
                title: Text(oneUser.subject),
                subtitle: Text(oneUser.customerName),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChatScreen(chatId: oneUser.id, title: oneUser.subject),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
