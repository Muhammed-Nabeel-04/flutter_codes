import 'dart:developer' show log;

import 'package:campus/features/Home/data/models/model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class AddSubjectScreenProvider extends ChangeNotifier {
  TextEditingController searchControllerSubject = TextEditingController();
  bool isloading = false;
  String? errorMessage;
  final RegExp reg = RegExp(r'^[a-zA-Z0-9]');

  List<dynamic> docsFilter = [];
  String searchingValue = '';

  @override
  void dispose() {
    searchControllerSubject.clear();
    searchControllerSubject.dispose();
    super.dispose();
  }

  void searchFilterSubject(String value, List<dynamic> docs) {
    // if (docsFilter.isEmpty) {
    //   docsFilter = List.from(docs);
    //   log(docsFilter.toString());
    // } else {
    searchingValue = value;
    docsFilter = docs
        .where((w) => w.name.toLowerCase().contains(value.trim().toLowerCase()))
        .toList();
    log(docsFilter.toString());
    // }
    notifyListeners();
  }

  // void addSubjectDialogBox(
  //   BuildContext context,
  //   String classId,
  //   List<String> allSubjects,
  // ) {
  //   String name = '';
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: Column(
  //         children: [
  //           Image.asset('assets/icons/books.png', height: 120, width: 120),
  //           const Text('Add Subjects', style: TextStyle(fontSize: 20)),
  //         ],
  //       ),
  //       content: TextField(
  //         decoration: const InputDecoration(label: Text('Enter Subjects')),
  //         onChanged: (value) => name = value.trim(),
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(context),
  //           child: const Text('Cancel'),
  //         ),
  //         ElevatedButton(
  //           onPressed: () async {
  //             Navigator.pop(context);
  //             final message = await addSubjectCollection(
  //               context,
  //               classId,
  //               name,
  //               allSubjects,
  //             );
  //             if (context.mounted) {
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 SnackBar(
  //                   content: Text(message ?? 'Subject added  succesfully'),
  //                 ),
  //               );
  //             }
  //           },
  //           child: const Text('Save'),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Future<void> submitOnClick(
    BuildContext context,
    String classId,
    String name,
    List<String> allSubjects,
  ) async {
    Navigator.pop(context);
    final message = await addSubjectCollection(
      context,
      classId,
      name,
      allSubjects,
    );
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message ?? 'Added successfully')));
    }
  }

  Future<String?> addSubjectCollection(
    BuildContext context,
    String classId,
    String name,
    List<String> allSubjects,
  ) async {
    if (name.isEmpty) return 'Subject name cannot be Empty';
    if (!reg.hasMatch(name)) return 'Enter valid subject name';
    if (allSubjects.contains(name)) {
      return 'Subject already exist';
    }
    try {
      isloading = true;
      notifyListeners();
      final doc = FirebaseFirestore.instance
          .collection('classes')
          .doc(classId)
          .collection('subjects')
          .doc();
      await doc.set(SubjectModel(id: doc.id, name: name).toMap());
      return null;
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
}
