import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_subject_screen_provider.dart';
import 'package:campus/features/Home/presentation/widgets/bottom_add_sheet.dart';
import 'package:campus/features/Home/presentation/widgets/custome_list_tile_widget.dart';
import 'package:campus/shared/widgets/custom_back_button_widget.dart';
import 'package:campus/shared/widgets/custom_app_bar_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class AddSubjectsScreen extends StatefulWidget {
  final String classId;
  final String className;
  const new({super.key, required this.classId, required this.className});

  @override
  State<AddSubjectsScreen> createState() => _AddSubjectsScreenState();
}

class _AddSubjectsScreenState extends State<AddSubjectsScreen> {
  final uuid = FirebaseAuth.instance.currentUser!.uid;
  List<String> allSubjects = [];

  @override
  Widget build(BuildContext context) {
    final subjectScreenProviderRead = context.read<AddSubjectScreenProvider>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        leading: true,
        title: 'Subjects',
        actions: [
          IconButton(
            onPressed: () {
              bottomSheetAdd(
                context,
                'Subject',
                'subjectScreen',
                widget.classId,
                allSubjects,
                // classScreenProviderRead.addClassDialogBox(context, uuid, allClasses)
              );
            },
            icon: const Icon(
              Icons.add,
              color: Colors.black,
              fontWeight: FontWeight.bold,
              size: 28,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('classes')
              .doc(widget.classId)
              .collection('subjects')
              .snapshots(),
          builder: (context, snap) {
            if (snap.hasError) {
              return Center(child: Text('Error ${snap.error}'));
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final List<SubjectModel> docs = snap.data!.docs
                .map((m) => SubjectModel.fromMap(m))
                .toList();
            if (docs.isEmpty) {
              return const Center(child: Text('No subjects yet, Tap + to add'));
            }

            allSubjects = docs.map((m) => m.name).toList();
            context.read<AddSubjectScreenProvider>().docsFilter = List.from(
              docs,
            );

            return CustomeListTileWidget(
              docs: docs,
              from: 'subjectScreen',
              title: 'Subjects',
            );
          },
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Theme.of(context).colorScheme.secondary,
      //   onPressed: () {
      //     subjectScreenProviderRead.addSubjectDialogBox(
      //       context,
      //       widget.classId,
      //       allSubjects,
      //     );
      //   },
      //   child: const Icon(
      //     Icons.add,
      //     fontWeight: FontWeight.bold,
      //     size: 30,
      //     color: Colors.white,
      //   ),
      // ),
    );
  }
}
