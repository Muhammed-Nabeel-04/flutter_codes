import 'dart:developer';

import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/widgets/custome_list_tile_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_tiltle_widget.dart';
import 'package:campus/shared/widgets/custom_app_bar_widget.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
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
  // bool initialized = false;

  @override
  Widget build(BuildContext context) {
    final classScreenProviderRead = context.read<AddClassScreenProvider>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,

        title: const Text(
          'My Classes',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.white,
          ),
        ),
        flexibleSpace: const CustomAppBarWidget(),

        centerTitle: true,
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: const Icon(Icons.info, color: Colors.white),
        //   ),
        // ],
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

            context.read<AddClassScreenProvider>().allDocs = List.from(docs);
            context.read<AddClassScreenProvider>().docsFilter = List.from(docs);
            final docsSet = docs.map((m) => int.parse(m.name)).toSet().toList()
              ..sort();

            context.read<AddClassScreenProvider>().docsFilterSet = [
              'All',
              ...docsSet,
            ];
            return CustomeListTileWidget(
              docs: docs,
              from: 'classScreen',
              title: 'Classes',
              // onTap: ,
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
          showModalBottomSheet(
            showDragHandle: true,
            context: context,
            builder: (context) {
              return SafeArea(
                child: SizedBox(
                  height: 350,
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.teal.shade100,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(Icons.school, size: 30),
                            ),
                            SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Add New Class'),
                                Text('Enter Class and Section details'),
                              ],
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.close, color: Colors.red),
                            ),
                          ],
                        ),
                        // Divider(),
                        SizedBox(height: 30),
                        Row(children: [Text('Class/Grade')]),
                        SizedBox(height: 6),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Class',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Colors.teal),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                width: 2,
                                color: Colors.teal,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                width: 3,
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          // onChanged: (value) => name = value.trim(),
                        ),
                        SizedBox(height: 10),
                        Row(children: [Text('Section')]),
                        SizedBox(height: 6),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Class',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Colors.teal),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                width: 2,
                                color: Colors.teal,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                width: 3,
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          // onChanged: (value) => name = value.trim(),
                        ),
                        SizedBox(height: 20),
                        CustomButtonWidget(
                          text: "Save Class",
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );

          // classScreenProviderRead.addClassDialogBox(context, uuid, allClasses);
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
