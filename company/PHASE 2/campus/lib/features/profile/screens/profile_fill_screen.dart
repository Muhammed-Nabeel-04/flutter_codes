import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/profile/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/validation/profile_validation.dart';
import 'package:campus/features/profile/widgets/custom_list_tile_widget.dart';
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
  TextEditingController phoneController = TextEditingController();
  TextEditingController classController = TextEditingController();

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<ProfileFillScreenProvider>();
    final providerRead = context.read<ProfileFillScreenProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                    onTap: () => showModalBottomSheet(
                      showDragHandle: true,
                      context: context,
                      builder: (context) {
                        return SizedBox(
                          // decoration: BoxDecoration(color: Colors.grey),
                          height: providerRead.imagePicked ? 300 : 230,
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
                                CustomListTileWidget(
                                  onTap: () => providerRead.selfieImagePicker(),
                                  title: 'Camera',
                                  icon: Icons.camera,
                                ),
                                SizedBox(height: 10),
                                CustomListTileWidget(
                                  onTap: () => providerRead.imagePicker(),
                                  title: 'Gallery',
                                  icon: Icons.image,
                                ),
                                SizedBox(height: 10),

                                if (providerRead.imagePicked)
                                  CustomListTileWidget(
                                    onTap: () {
                                      providerRead.clearProfileImage();
                                      debugPrint(
                                        providerRead.imagePath.toString(),
                                      );
                                    },
                                    title: 'Delete',
                                    icon: Icons.delete,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    child: Stack(
                      // alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade300,
                          radius: 67,
                          backgroundImage: providerWatch.imagePicked
                              ? FileImage(providerWatch.imagePath!)
                              : null,

                          child: !providerWatch.imagePicked
                              ? Icon(Icons.person_outlined, size: 55)
                              : null,
                        ),
                        // Positioned( bottom: 5, right: 5,child: Icon(Icons.edit),)

                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: CircleAvatar(
                            radius: 17,
                            backgroundColor: Colors.white70,
                            child: Icon(Icons.edit, size: 20),
                          ),
                        ),
                      ],
                    ),
                  ),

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
                    controller: classController,
                    label: 'Class',
                    hint: 'Enter class',
                    validator: (value) =>
                        ProfileValidation().classValidation(value),
                  ),
                  SizedBox(height: 20),

                  TextformfieldWidget(
                    controller: rollController,
                    label: 'Roll',
                    hint: 'Enter Roll no.',
                    validator: (value) =>
                        ProfileValidation().rollValidation(value),
                  ),
                  SizedBox(height: 20),
                  TextformfieldWidget(
                    controller: phoneController,
                    label: 'Phone',
                    hint: 'Enter Phone no.',
                    validator: (value) =>
                        ProfileValidation().phoneValidation(value),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomButtonWidget(
                text: 'Submit',
                onPressed: () async{
                 await providerRead.addProfileDetails(
                    context,
                    nameController.text.trim(),
                    classController.text.trim(),
                    rollController.text.trim(),
                    phoneController.text.trim(),
                    providerRead.path!
                  );
                },
              ),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
