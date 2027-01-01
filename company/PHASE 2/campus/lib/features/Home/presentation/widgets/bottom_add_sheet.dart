import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_subject_screen_provider.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

// class BottomAddSheet extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ;
//   }
// }

Future<dynamic> bottomSheetAdd(
  BuildContext context,
  String title,
  String from,
  String classId,

  List<String> allClasses,
  // void Function()? onPressed,
) {
  String name = '';
  String section = '';
  String subject = '';
  return showModalBottomSheet(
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
                        Text(
                          'Add New $title',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 23,
                          ),
                        ),
                        from == 'classScreen'
                            ? Text('Enter Class and Section details')
                            : Text('Enter $title name'),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(Icons.close, color: Colors.black45),
                      ),
                    ),
                  ],
                ),
                // Divider(),
                SizedBox(height: 30),
                Row(
                  children: [
                    from == 'classScreen'
                        ? Text('$title/Grade')
                        : Text('$title '),
                  ],
                ),
                SizedBox(height: 6),
                TextField(
                  onChanged: from == 'classScreen'
                      ? (value) => name = value.trim()
                      : (value) => subject = value.trim(),
                  decoration: InputDecoration(
                    hintText: 'Enter $title',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.teal),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(width: 2, color: Colors.teal),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(width: 3, color: Colors.teal),
                    ),
                  ),
                  // onChanged: (value) => name = value.trim(),
                ),
                if (from == 'classScreen') ...[
                  SizedBox(height: 10),
                  Row(children: [Text('Enter Section')]),
                  SizedBox(height: 6),
                  TextField(
                    keyboardType: TextInputType.name,
                    onChanged: (value) => section = value.trim(),
                    decoration: InputDecoration(
                      hintText: 'Section',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.teal),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(width: 2, color: Colors.teal),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(width: 3, color: Colors.teal),
                      ),
                    ),
                    // onChanged: (value) => name = value.trim(),
                  ),
                ],
                SizedBox(height: 20),
                CustomButtonWidget(
                  text: "Save $title",
                  onPressed: from == 'classScreen'
                      ? () async {
                          await context
                              .read<AddClassScreenProvider>()
                              .submitOnClick(
                                context,
                                classId,
                                name,
                                section,
                                allClasses,
                              );
                        }
                      // : null,
                      : () async {
                          await context
                              .read<AddSubjectScreenProvider>()
                              .submitOnClick(
                                context,
                                classId,
                                subject,
                                allClasses,
                              );
                        },

                  // ()=> onPressed
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
