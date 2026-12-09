import 'package:chat_app/chat_screen.dart';
import 'package:chat_app/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class CustomerScreenProvider extends ChangeNotifier{
    Future<void> newTicket(BuildContext context) async {
    final controller = TextEditingController();
    final subject = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('New ticket'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Any help?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, null),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text('Create'),
          ),
        ],
      ),
    );
    if (subject == null || subject.isEmpty) return;

    final user = FirebaseAuth.instance.currentUser!;
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    final profile = SupportChatModel.fromMap(userDoc);

    final ref = await FirebaseFirestore.instance
        .collection('support_chats')
        .doc();
    ref.set(
      SupportChatModel(
        id: ref.id,
        customerName: profile.customerName,
        create: null,
        customerId: user.uid,
        status: 'open',
        subject: subject,
      ).toMap(),
    );

    if (!context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(chatId: ref.id, title: subject),
      ),
    );
  }
}