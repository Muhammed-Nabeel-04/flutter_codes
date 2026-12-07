import 'package:chat_app/chat_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class CunstomerHome extends StatelessWidget {
  const new({super.key});

  Future<void> newTicket(BuildContext context) async {
    final controller = TextEditingController();
    final subject = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('New ticket'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'what do u need help with',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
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

    final ref = await FirebaseFirestore.instance
        .collection('support_chats')
        .add({
          'customerId': user.uid,
          'costomerName': userDoc.data()?['username'] ?? '',
          'subject': subject,
          'status': 'open',
          'create': FieldValue.serverTimestamp(),
        });

    if (!context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(chatId: ref.id, title: subject),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final uuid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text(
          'My Tickets',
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => newTicket(context),
        icon: const Icon(Icons.add),
        label: const Text('New Ticket'),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('support_chats')
            .where('customerId', isEqualTo: uuid)
            .snapshots(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData){
            return const Center(child: CircularProgressIndicator());}

          final docs = snap.data!.docs.toList()
            ..sort((a, b) {
              final ta = a['create'] as Timestamp?;
              final tb = b['create'] as Timestamp?;
              if (ta == null) return -1;
              if (tb == null) return 1;
              return tb.compareTo(ta);
            });

          if (docs.isEmpty) {
            Center(child: Text("No  tickets yet. Tap 'New ticket'."));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final d = docs[i];
              final resolved = d['status'] == 'resolved';

              return ListTile(
                title: Text(d['subject']),
                subtitle: Text(resolved ? 'Resolved' : 'Open'),
                leading: Icon(
                  resolved ? Icons.check_circle : Icons.chat_bubble_outline,
                  color: resolved ? Colors.green : null,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChatScreen(chatId: d.id, title: d['subject']),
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
