import 'package:chat_app/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String title;
  const new({super.key, required this.chatId, required this.title});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final uuid = FirebaseAuth.instance.currentUser!.uid;
  bool isAgent = false;

  late final chatref = FirebaseFirestore.instance
      .collection('support_chats')
      .doc(widget.chatId);

  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance.collection('users').doc(uuid).get().then((doc) {
      if (mounted) {
        setState(() => isAgent = doc.data()?['role'] == "agent");
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    controller.clear();

    try {
      await chatref
          .collection('messages')
          .add(ChatModel(senderId: uuid, create: null, text: text).toMap());
    } catch (e) {
      debugPrint('Firestore write error $e');
    }
  }

  Future<void> resolve() async {
    await chatref.update({'status': 'resolved'});
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: chatref.snapshots(),
      builder: (context, chatsnap) {
        final resolved = chatsnap.data?.data()?['status'] == 'resolved';

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.title),
            actions: [
              if (isAgent && !resolved)
                TextButton.icon(
                  label: Text('Resolve'),
                  onPressed: resolve,
                  icon: Icon(Icons.check_circle_outline),
                ),
            ],
          ),

          body: Column(
            children: [
              Expanded(
                child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: chatref
                      .collection('messages')
                      .orderBy('create', descending: true)
                      .snapshots(),
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return Center(child: Text('Error: ${snap.error}'));
                    }
                    if (!snap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final docs = snap.data!.docs;
                    if (docs.isEmpty) {
                      return const Center(child: Text('No messages yet'));
                    }
                    return ListView.builder(
                      padding: EdgeInsets.all(12),
                      itemCount: docs.length,
                      reverse: true,
                      itemBuilder: (context, i) {
                        final m = docs[i].data();
                        final mine = m['senderId'] == uuid;
                        return Align(
                          alignment: mine
                              ? AlignmentGeometry.centerRight
                              : AlignmentGeometry.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            // padding: con,
                            color: mine ? Colors.blueGrey : Colors.grey,
                            child: Text(m['text'] ?? ''),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              if (resolved)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  color: Colors.green,
                  child: Text('This chat is resolved'),
                )
              else
                SafeArea(
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(onPressed: send, icon: Icon(Icons.send)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
