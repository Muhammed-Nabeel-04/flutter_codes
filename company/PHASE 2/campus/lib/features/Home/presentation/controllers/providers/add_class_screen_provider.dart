import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/widgets/show_dialog_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class AddClassScreenProvider extends ChangeNotifier {
  String? errorMessage;
  bool isloading = false;
  final RegExp reg = RegExp(r'^[a-zA-Z0-9]');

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
          section: section,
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
}
