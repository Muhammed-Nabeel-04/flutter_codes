import 'package:chat_app/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreenProvider extends ChangeNotifier {

  final String chatId = '';
  final String title = '';

  //  ChatScreenProvider({
  //   required this.chatId,
  //   required this.title
  //  })
    

    void getDatas(String chatId, String title){
      chatId = chatId;
      title = title;
    }
  


   TextEditingController controller = TextEditingController();
  final uuid = FirebaseAuth.instance.currentUser!.uid;

  late final chatref = FirebaseFirestore
      .instance
      .collection('support_chats')
      .doc(chatId);



Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    controller.clear();

    try {
      await chatref.collection('messages').add(
        ChatModel(senderId: uuid, create: null, text: text).toMap()
      //   {
      //   'senderId': uuid,
      //   'text': text,
      //   'createdAt': FieldValue.serverTimestamp(),
      // }
      );
    } catch (e) {
      debugPrint('Firestore write error $e');
    }
  }


  Future<void> resolve() async {
    await chatref.update({'status': 'resolved'});
  }
}