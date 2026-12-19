import 'package:campus/features/profile/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/validation/profile_validation.dart';
import 'package:campus/shared/widgets/textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileFillScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfileFillScreen> createState() => _ProfileFillScreenState();
}

// Teacher (subject, class assigned),
// Student (class, roll no),
// Parent (linked student ID).

class _ProfileFillScreenState extends State<ProfileFillScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController rollController = TextEditingController();

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<ProfileFillScreenProvider>();
    final providerRead = context.read<ProfileFillScreenProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                Text(
                  'Profile',
                  style: TextStyle(
                    fontFamily: 'titleFont',
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                SizedBox(height: 30),

                GestureDetector(
                  onLongPress: () => showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return Container(
                        // decoration: BoxDecoration(color: Colors.grey),
                        // height: 300,
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(
                                'Profile Picture',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 30),
                              ListTile(
                                tileColor: Colors.teal.shade50,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide.none,
                                  borderRadius: BorderRadiusGeometry.circular(
                                    30,
                                  ),
                                ),
                                // Theme.of(context).colorScheme.primary,
                                leading: Icon(Icons.camera),
                                title: Text('Camera'),
                              ),
                              SizedBox(height: 10),
                              ListTile(
                                tileColor: Colors.teal.shade50,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide.none,
                                  borderRadius: BorderRadiusGeometry.circular(
                                    30,
                                  ),
                                ),
                                // Theme.of(context).colorScheme.primary,
                                leading: Icon(Icons.image),
                                title: Text('Gallery'),
                              ),
                              SizedBox(height: 10),

                              ListTile(
                                tileColor: Colors.teal.shade50,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide.none,
                                  borderRadius: BorderRadiusGeometry.circular(
                                    30,
                                  ),
                                ),
                                // Theme.of(context).colorScheme.primary,
                                leading: Icon(Icons.delete),
                                title: Text('Delete'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  onTap: () => providerRead.imagePicker(),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey.shade300,
                    radius: 67,
                    backgroundImage: providerWatch.imagePicked
                        ? FileImage(providerWatch.imagePath!)
                        : null,

                    child: !providerWatch.imagePicked
                        ? Icon(Icons.person_outlined, size: 55)
                        : null,
                  ),
                ),

                // Container(
                //   height: 130,
                //   width: 130,
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(30),
                //   ),
                // ),
                SizedBox(height: 30),
                TextformfieldWidget(
                  controller: nameController,
                  label: 'Name',
                  hint: 'Enter Name',
                  validator: (value) =>
                      ProfileValidation().nameValidator(value),
                ),
                SizedBox(height: 20),
                TextformfieldWidget(
                  controller: rollController,
                  label: 'Roll',
                  hint: 'Enter Roll no.',
                  validator: (value) =>
                      ProfileValidation().rollValidation(value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
