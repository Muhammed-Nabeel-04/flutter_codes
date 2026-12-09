import 'package:chat_app/chat_screen.dart';
import 'package:chat_app/data_model.dart';
import 'package:chat_app/provider/customer_screen_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CunstomerHome extends StatelessWidget {
  const new({super.key});


  @override
  Widget build(BuildContext context) {
    final uuid = FirebaseAuth.instance.currentUser!.uid;
      final newTicketRead = context.read<CustomerScreenProvider>();


    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Text(
          'Customer Screen',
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
        onPressed: () => newTicketRead.newTicket(context),
        icon: const Icon(Icons.add),
        label: const Text('New Ticket'),
      ),

      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('support_chats')
            .where('customerId', isEqualTo: uuid)
            .snapshots(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs.map(SupportChatModel.fromMap).toList()
            ..sort((a, b) {
              // final ta = a['create'] as Timestamp?;
              // final tb = b['create'] as Timestamp?;
              if (a.create == null) return -1;
              if (b.create == null) return 1;
              return b.create!.compareTo(a.create!);
            });

          if (docs.isEmpty) {
            return Center(child: Text("No  tickets yet. Tap 'New ticket'."));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final d = docs[i];

              return ListTile(
                title: Text(d.subject),
                subtitle: Text(d.isResolved ? 'Resolved' : 'Open'),
                leading: Icon(
                  d.isResolved ? Icons.check_circle : Icons.chat_bubble_outline,
                  color: d.isResolved ? Colors.green : null,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChatScreen(chatId: d.id, title: d.subject),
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
