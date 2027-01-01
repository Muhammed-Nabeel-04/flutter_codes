import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/screens/add_subjects_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class AddClassScreenProvider extends ChangeNotifier {
  TextEditingController searchControllerClass = TextEditingController();
  String? errorMessage;
  bool isloading = false;
  final RegExp reg = RegExp(r'^[a-zA-Z0-9]');
  List docsFilterSet = [];

  List<dynamic> docsFilter = [];
  String searchingValue = '';

  int? selectedItx = 0;

  List<ClassModel> allDocs = [];

  int calculateSections() {
    Set sectionSet = allDocs.map((m) => m.section.toLowerCase()).toSet();
    return sectionSet.length;
  }

  void choiceChipSelection(bool value, int i) {
    selectedItx = value ? i : 0;
    notifyListeners();
  }

  void chipSelection(String value, List docs) {
    searchControllerClass.clear();
    if (value != 'All') {
      searchFilterClass(value, docs);
    } else if (value == 'All') {
      docsFilter = allDocs;
    }
  }

  // danger----------------------------
  void searchFilterClass(String value, List docs) {
    searchingValue = value.trim().toLowerCase();

    final searchWords = searchingValue
        .split(' ')
        .where((s) => s.isNotEmpty)
        .toList();

    docsFilter = docs.where((w) {
      final combined = '${w.name.toLowerCase()} ${w.section.toLowerCase()}';

      final combinedWords = combined
          .split(' ')
          .where((s) => s.isNotEmpty)
          .toList();

      return searchWords.every((word) {
        if (int.tryParse(word) != null) {
          return combinedWords.contains(word);
        }

        return combined.contains(word);
      });
    }).toList();
    notifyListeners();
  }

  void navToSubjectScreen(BuildContext context, int i) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddSubjectsScreen(
          classId: docsFilter[i].id,
          className: docsFilter[i].name,
        ),
      ),
    );
    // searchControllerClass.clear();
    // searchControllerClass.dispose();
    notifyListeners();
  }

  // void addClassBottomSheet(
  // BuildContext context,
  // String uuid,
  // List<String> allClasses,
  // ) {
  //   String name = '';
  //   String section = '';

  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true, // Allows the sheet to resize above the keyboard
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (ctx) => Padding(
  //       // Adds padding at the bottom equal to the keyboard's height
  //       padding: EdgeInsets.only(
  //         bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
  //         top: 20,
  //         left: 20,
  //         right: 20,
  //       ),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           // Optional drag handle at the top
  //           Container(
  //             width: 40,
  //             height: 4,
  //             margin: const EdgeInsets.only(bottom: 16),
  //             decoration: BoxDecoration(
  //               color: Colors.grey[300],
  //               borderRadius: BorderRadius.circular(10),
  //             ),
  //           ),
  //           Image.asset('assets/icons/class.png', height: 100, width: 100),
  //           const SizedBox(height: 10),
  //           const Text(
  //             'Add Class',
  //             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  //           ),
  //           const SizedBox(height: 16),
  //           TextField(
  //             decoration: const InputDecoration(
  //               labelText: 'Enter class Name',
  //               border: OutlineInputBorder(),
  //             ),
  //             onChanged: (value) => name = value.trim(),
  //           ),
  //           const SizedBox(height: 12),
  //           TextField(
  //             decoration: const InputDecoration(
  //               labelText: 'Enter Section',
  //               border: OutlineInputBorder(),
  //             ),
  //             onChanged: (value) => section = value.trim(),
  //           ),
  //           const SizedBox(height: 20),
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.end,
  //             children: [
  //               TextButton(
  //                 onPressed: () {
  //                   Navigator.pop(ctx);
  //                 },
  //                 child: const Text('Cancel'),
  //               ),
  //               const SizedBox(width: 8),
  //               ElevatedButton(
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: Theme.of(context).colorScheme.secondary,
  //                 ),
  //                 onPressed: () async {
  //                   Navigator.pop(ctx);
  //                   final message = await addClassCollection(
  //                     context, // Passed parent context instead of popped ctx
  //                     name,
  //                     section,
  //                     uuid,
  //                     allClasses,
  //                   );
  //                   if (context.mounted) {
  //                     ScaffoldMessenger.of(context).showSnackBar(
  //                       SnackBar(content: Text(message ?? 'Added successfully')),
  //                     );
  //                   }
  //                 },
  //                 child: isloading
  //                     ? const SizedBox(
  //                         height: 20,
  //                         width: 20,
  //                         child: CircularProgressIndicator(
  //                           color: Colors.white,
  //                           strokeWidth: 2,
  //                         ),
  //                       )
  //                     : const Text(
  //                         'Save',
  //                         style: TextStyle(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.bold,
  //                         ),
  //                       ),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Future<void> submitOnClick(
    BuildContext context,
    String uuid,
    String name,
    String section,

    List<String> allClasses,
  ) async {
    Navigator.pop(context);
    final message = await addClassCollection(
      context, // Passed parent context instead of popped ctx
      name,
      section,
      uuid,
      allClasses,
    );
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message ?? 'Added successfully')));
    }
  }

  void addClassDialogBox(
    BuildContext context,
    String uuid,
    List<String> allClasses,
  ) {
    String name = '';
    String section = '';

    showDialog(
      context: context,
      builder: (ctx) =>
          // ShowDialogWidget(
          //   isloading: isloading,
          //   name: name,
          //   section: section,
          //   uuid: uuid,
          //   allClasses: allClasses,
          //   image: 'class.png',
          //   title: 'Class',
          //   from: 'classScreen',
          // ),
          AlertDialog(
            title: Column(
              children: [
                Image.asset('assets/icons/class.png', height: 120, width: 120),
                const SizedBox(height: 10),
                const Text('Add Class', style: TextStyle(fontSize: 20)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Enter class Name',
                  ),
                  onChanged: (value) => name = value.trim(),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Enter Section'),
                  onChanged: (value) => section = value.trim(),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
                onPressed: () async {
                  Navigator.pop(ctx);
                  final message = await addClassCollection(
                    ctx,
                    name,
                    section,
                    uuid,
                    allClasses,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message ?? 'Added  succesfully')),
                    );
                  }
                },
                child: isloading
                    ? const CircularProgressIndicator()
                    : const Text(
                        'Save',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
    );
  }

  Future<String?> addClassCollection(
    BuildContext context,
    String name,
    String section,
    String uuid,
    List<String> allClasses,
  ) async {
    if (name.isEmpty || section.isEmpty) return 'Fields cannot be Empty';
    if (!reg.hasMatch(name) || !reg.hasMatch(section)) {
      return 'Enter valid Class name';
    }
    if (allClasses.contains('${name.toLowerCase()} ${section.toLowerCase()}')) {
      return 'Class already exist';
    }
    try {
      isloading = true;
      final doc = FirebaseFirestore.instance.collection('classes').doc();
      await doc.set(
        ClassModel(
          id: doc.id,
          name: name,
          section: section.toUpperCase(),
          teacherId: uuid,
        ).toMap(),
      );
    } catch (e) {
      errorMessage = e.toString();
      if (context.mounted) {
        return 'Failed due to $errorMessage';
      }
    } finally {
      isloading = false;
      notifyListeners();
    }
    return null;
  }

  // Stream<QuerySnapshot<Map<String, dynamic>>>
  // void getStreamClass(String uuid) {
  // List<dynamic> allDocs =  FirebaseFirestore.instance
  //       .collection('classes')
  //       .where('teacherId', isEqualTo: uuid)
  //       .orderBy('createdAt', descending: true)
  //       .snapshots()
  //       .map((snap) {
  //         return snap.docs.map((doc) => ClassModel.fromMap(doc));
  //       }).toList();
  // }

  void getStreamClass(String uuid) {
    FirebaseFirestore.instance
        .collection('classes')
        .where('teacherId', isEqualTo: uuid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snap) {
          allDocs = snap.docs.map((doc) => ClassModel.fromMap(doc)).toList();
        });
  }
}
