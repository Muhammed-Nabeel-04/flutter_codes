import 'dart:developer';

import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/widgets/custome_list_tile_widget.dart';
import 'package:campus/shared/widgets/back_button_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class AddClassScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  final uuid = FirebaseAuth.instance.currentUser!.uid;
  // final uuid = user!.uid;
  List<String> allClasses = [];

  @override
  Widget build(BuildContext context) {
    final classScreenProviderRead = context.read<AddClassScreenProvider>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: const CustomeBackButtonWidget(),
        title: const Text(
          'My Class',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('classes')
              .where('teacherId', isEqualTo: uuid)
              .orderBy('createdAt', descending: true)
              .snapshots(),
          builder: (context, snap) {
            if (snap.hasError) {
              return Center(child: SelectableText('Error ${snap.error}'));
            }
            if (!snap.hasData || classScreenProviderRead.isloading) {
              return const Center(child: CircularProgressIndicator());
            }
            final List<ClassModel> docs = snap.data!.docs
                .map((m) => ClassModel.fromMap(m))
                .toList();

            if (docs.isEmpty) {
              return const Center(child: Text('No classes yet, Tap + to add'));
            }

            allClasses = docs
                .map(
                  (m) => '${m.name.toLowerCase()} ${m.section.toLowerCase()}',
                )
                .toList();
            log(allClasses.toString());
            return CustomeListTileWidget(
              docs: docs,
              from: 'classScreen',
              title: 'Classes',
            );

            // return ListView.builder(
            //   itemCount: docs.length,
            //   itemBuilder: (context, i) {
            //     return ListTile(
            //       title: Text(docs[i].name),
            //       subtitle: Text(docs[i].section),
            //       onTap: () => Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //           builder: (_) => AddSubjectsScreen(classId: docs[i].id, className: docs[i].name,),
            //         ),
            //       ),
            //     );
            //   },
            // );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        onPressed: () {
          classScreenProviderRead.addClassDialogBox(context, uuid, allClasses);
        },
        child: const Icon(
          Icons.add,
          fontWeight: FontWeight.bold,
          size: 30,
          color: Colors.white,
        ),
      ),
    );
  }
}
