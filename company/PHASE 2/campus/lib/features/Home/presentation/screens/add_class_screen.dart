import 'package:campus/shared/widgets/back_button_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class AddClassScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {

  final user = FirebaseAuth.instance.currentUser!.uid;
  // final uuid = user!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CustomeBackButtonWidget(),
        title: Text('My Class', style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),

      body: Padding(padding: EdgeInsetsGeometry.all(20),
      child: StreamBuilder(stream: FirebaseFirestore.instance.collection('users').doc(), builder: (context, snap){}),
      ),


       floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        onPressed: () {},
        child: Icon(
          Icons.add,
          fontWeight: FontWeight.bold,
          size: 30,
          color: Colors.white,
        ),
      ),
    );
  }
}