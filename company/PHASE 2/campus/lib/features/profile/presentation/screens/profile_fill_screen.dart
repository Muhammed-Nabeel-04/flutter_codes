import 'package:campus/Core/utils/Validation/auth_validation.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/profile/presentation/controllers/providers/profile_screen_provider.dart';
import 'package:campus/shared/widgets/custom_circleavathar.dart';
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
  final _form = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeScreenProvider>().getUserData(context);

      // if (!context.read<HomeScreenProvider>().isloading) {
        final userData = context.read<HomeScreenProvider>().userData;
        context.read<ProfileFillScreenProvider>().manageTextfield(userData!);
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileProviderWatch = context.watch<ProfileFillScreenProvider>();
    final profileProviderRead = context.read<ProfileFillScreenProvider>();

    return Scaffold(
      body: profileProviderWatch.isloading
          ? Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsetsGeometry.all(16),
                  child: Form(
                    key: _form,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Profile',
                          style: TextStyle(
                            fontFamily: 'titleFont',
                            fontWeight: FontWeight.bold,
                            fontSize: 40,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                        SizedBox(height: 10),

                        CustomCircleavathar(onClick: true, calling: 'profile'),

                        SizedBox(height: 10),

                        TextformfieldWidget(
                          controller: profileProviderWatch.mailController,
                          label: 'Email',
                          hint: 'Enter Email',
                          readOnly: true,
                        ),
                        SizedBox(height: 20),
                        TextformfieldWidget(
                          controller: profileProviderWatch.nameController,
                          label: 'Name',
                          hint: 'Enter Name',
                          validator: (value) =>
                              AuthValidation().nameValidator(value),
                        ),

                        if (profileProviderWatch.userCurrentData?.role ==
                            'teacher') ...[
                          SizedBox(height: 20),
                          TextformfieldWidget(
                            controller: profileProviderWatch.subjectController,
                            label: 'Subject',
                            hint: 'Enter Subject',
                            validator: (value) =>
                                AuthValidation().subjectValidation(value),
                          ),
                          SizedBox(height: 20),
                          TextformfieldWidget(
                            controller: profileProviderWatch.classController,
                            label: 'Class',
                            hint: 'Enter Class',
                            validator: (value) =>
                                AuthValidation().classValidation(value),
                          ),
                        ],

                        if (profileProviderWatch.userCurrentData?.role ==
                            'parent') ...[
                          SizedBox(height: 20),
                          TextformfieldWidget(
                            controller:
                                profileProviderWatch.studentIdController,
                            label: 'Student Id',
                            hint: 'Enter Student Id',
                            validator: (value) =>
                                AuthValidation().studentIdValidation(value),
                          ),
                        ],

                        if (profileProviderWatch.userCurrentData?.role ==
                            'student') ...[
                          SizedBox(height: 20),
                          TextformfieldWidget(
                            controller: profileProviderWatch.classController,
                            label: 'Class',
                            hint: 'Enter class',
                            validator: (value) =>
                                AuthValidation().classValidation(value),
                          ),
                          SizedBox(height: 20),

                          TextformfieldWidget(
                            controller: profileProviderWatch.rollController,
                            label: 'Roll',
                            hint: 'Enter Roll no.',
                            type: TextInputType.number,
                            validator: (value) =>
                                AuthValidation().rollValidation(value),
                          ),
                          SizedBox(height: 20),
                          TextformfieldWidget(
                            controller: profileProviderWatch.phoneController,
                            label: 'Phone',
                            hint: 'Enter Phone no.',
                            type: TextInputType.phone,
                            validator: (value) =>
                                AuthValidation().phoneValidation(value),
                          ),
                        ],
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
                onPressed: () async {
                  if (profileProviderRead.path == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please select image')),
                    );
                    return;
                  }
                  if (!_form.currentState!.validate()) return;
                  await profileProviderRead.addProfileDetails(
                    context,
                    profileProviderRead.nameController.text.trim(),
                    profileProviderRead.classController.text.trim(),
                    profileProviderRead.rollController.text.trim(),
                    profileProviderRead.phoneController.text.trim(),
                    profileProviderRead.path!,
                    profileProviderRead.studentIdController.text.trim(),
                    profileProviderRead.subjectController.text.trim(),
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
