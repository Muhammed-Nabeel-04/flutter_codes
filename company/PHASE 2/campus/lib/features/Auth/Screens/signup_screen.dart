import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/profile/validation/profile_validation.dart';
import 'package:campus/features/profile/widgets/custom_list_tile_widget.dart';
import 'package:campus/features/Auth/Widget/custom_segmented_button_widget.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/Auth/Widget/custom_divider_widget.dart';
import 'package:campus/shared/widgets/custom_tiltle_widget.dart';
import 'package:campus/features/Auth/Widget/o_auth_widget.dart';
import 'package:campus/shared/widgets/textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _form = GlobalKey<FormState>();

  // @override
  // void initState() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (mounted) {
  //       context.read<AuthenticationProvider>().clearControler();
  //     }
  //   });
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    // final isDark = Theme.of(context).brightness == Brightness.dark;
    final authenticationProviderWatch = context.watch<AuthenticationProvider>();
    final authenticationProviderRead = context.read<AuthenticationProvider>();

    return Scaffold(
      // backgroundColor: isDark
      //     ? Colors.black
      //     : const Color.fromARGB(255, 238, 238, 238),
      body: Center(
        // child: SingleChildScrollView(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTiltleWidget(
                    title: 'Create Account',
                    subTitle: 'Sign up to start your journey with Campus',
                  ),

                  CustomSegmentedButtonWidget(
                    selectedOption: authenticationProviderWatch.selectedOption,
                    onChange: authenticationProviderRead.roleTile,
                  ),

                  SizedBox(height: 5),

                  OauthWidget(
                    image: authenticationProviderWatch.googleIsloading
                        ? null
                        : 'Google_logo.png',
                    text: 'Google',
                    onPressed: () async {
                      await authenticationProviderRead.googleLogin(
                        context,
                        authenticationProviderRead
                            .groupValue[authenticationProviderRead
                            .selectedOption],
                      );
                      authenticationProviderRead.clearControler();
                    },
                  ),

                  CustomDividerWidget(), // divider ------------- Or ----------------

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    // color: Colors.grey,
                    height: 490,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () => showModalBottomSheet(
                                showDragHandle: true,
                                context: context,
                                builder: (context) {
                                  return SizedBox(
                                    // decoration: BoxDecoration(color: Colors.grey),
                                    height:
                                        authenticationProviderRead.imagePicked
                                        ? 300
                                        : 230,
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
                                            onTap: () =>
                                                authenticationProviderRead
                                                    .selfieImagePicker(),
                                            title: 'Camera',
                                            icon: Icons.camera,
                                          ),
                                          SizedBox(height: 10),
                                          CustomListTileWidget(
                                            onTap: () =>
                                                authenticationProviderRead
                                                    .imagePicker(),
                                            title: 'Gallery',
                                            icon: Icons.image,
                                          ),
                                          SizedBox(height: 10),

                                          if (authenticationProviderRead
                                              .imagePicked)
                                            CustomListTileWidget(
                                              onTap: () {
                                                authenticationProviderRead
                                                    .clearProfileImage();
                                                debugPrint(
                                                  authenticationProviderRead
                                                      .imagePath
                                                      .toString(),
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
                                    radius: 60,
                                    backgroundImage:
                                        authenticationProviderWatch.imagePicked
                                        ? FileImage(
                                            authenticationProviderWatch
                                                .imagePath!,
                                          )
                                        : null,

                                    child:
                                        !authenticationProviderWatch.imagePicked
                                        ? Icon(
                                            Icons.person_outlined,
                                            size: 55,
                                            color: Color(0xFF616161),
                                          )
                                        : null,
                                  ),
                                  // Positioned( bottom: 5, right: 5,child: Icon(Icons.edit),)

                                  Positioned(
                                    bottom: 5,
                                    right: 5,
                                    child: CircleAvatar(
                                      radius: 15,
                                      backgroundColor: Colors.white70,
                                      child: Icon(Icons.edit, size: 18),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            TextformfieldWidget(
                              controller:
                                  authenticationProviderWatch.emailController,
                              label: 'Email',
                              hint: 'name@gmail.com',
                              validator: (value) =>
                                  AuthValidation().emailValidation(value),
                            ),

                            SizedBox(height: 20),

                            TextformfieldWidget(
                              controller:
                                  authenticationProviderWatch.nameController,
                              label: 'Name',
                              hint: 'Enter Name',
                              validator: (value) =>
                                  ProfileValidation().nameValidator(value),
                            ),

                            if (authenticationProviderRead.selectedOption ==
                                1) ...[
                              SizedBox(height: 20),
                              TextformfieldWidget(
                                controller: authenticationProviderWatch
                                    .studentIdController,
                                label: 'Student Id',
                                hint: 'Enter Id',
                                validator: (value) =>
                                    AuthValidation().studentIdValidation(value),
                              ),
                            ],
                            // --------------------------------------------------------------------------------------------------------------------
                            if (authenticationProviderRead.selectedOption ==
                                2) ...[
                              SizedBox(height: 20),
                              TextformfieldWidget(
                                controller: authenticationProviderWatch
                                    .subjectController,
                                label: 'Subject',
                                hint: 'Enter Subject',
                                validator: (value) =>
                                    AuthValidation().subjectValidation(value),
                              ),
                              SizedBox(height: 20),
                              TextformfieldWidget(
                                controller:
                                    authenticationProviderWatch.classController,
                                label: 'Class',
                                hint: 'Enter Class',
                                validator: (value) =>
                                    ProfileValidation().classValidation(value),
                              ),
                            ],

                            //----------------------------------------------------------------------------------------
                            if (authenticationProviderRead.selectedOption ==
                                0) ...[
                              SizedBox(height: 20),
                              TextformfieldWidget(
                                controller: authenticationProviderWatch
                                    .usernameController,
                                label: 'Username',
                                hint: 'Enter Username',
                                validator: (value) =>
                                    AuthValidation().userNameValidation(value),
                              ),
                              SizedBox(height: 20),

                              TextformfieldWidget(
                                controller:
                                    authenticationProviderWatch.classController,
                                label: 'Class',
                                hint: 'Enter class',
                                validator: (value) =>
                                    ProfileValidation().classValidation(value),
                              ),
                              SizedBox(height: 20),

                              TextformfieldWidget(
                                controller:
                                    authenticationProviderWatch.rollController,
                                label: 'Roll',
                                hint: 'Enter Roll no.',
                                type: TextInputType.number,
                                validator: (value) =>
                                    ProfileValidation().rollValidation(value),
                              ),
                              SizedBox(height: 20),
                              TextformfieldWidget(
                                controller:
                                    authenticationProviderWatch.phoneController,
                                label: 'Phone',
                                hint: 'Enter Phone no.',
                                type: TextInputType.phone,
                                validator: (value) =>
                                    ProfileValidation().phoneValidation(value),
                              ),
                            ],
                            //-----------------------------------------------------------------------------------
                            SizedBox(height: 20),

                            TextformfieldWidget(
                              controller: authenticationProviderWatch
                                  .passwordController,
                              label: 'Password',
                              hint: 'Enter Password',
                              validator: (value) =>
                                  AuthValidation().passwValidationSignUp(value),
                              sufixIcon: true,
                              show: authenticationProviderWatch.show,
                            ),

                            SizedBox(height: 20),

                            TextformfieldWidget(
                              controller: authenticationProviderWatch
                                  .confirmPasswordController,
                              label: 'Confirm Password',
                              hint: 'Confirm Password',
                              validator: (value) =>
                                  AuthValidation().confirmPasswValidation(
                                    value,
                                    authenticationProviderWatch
                                        .passwordController
                                        .text
                                        .trim(),
                                  ),
                              sufixIcon: true,
                              show: authenticationProviderWatch.show,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  CustomButtonWidget(
                    text: authenticationProviderWatch.loginIsloading
                        ? null
                        : 'Sign Up',
                    onPressed: () async {
                      if (!authenticationProviderRead.imagePicked) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please add image', textAlign: TextAlign.center,)),
                          
                        );
                        return ;
                      }
                      if (!_form.currentState!.validate()) return;
                      await authenticationProviderRead.signUp(
                        context,
                        authenticationProviderRead.emailController.text.trim(),
                        authenticationProviderRead.passwordController.text
                            .trim(),
                        authenticationProviderRead.usernameController.text
                            .trim(),
                        authenticationProviderRead
                            .groupValue[authenticationProviderRead
                            .selectedOption],
                        authenticationProviderRead.nameController.text.trim(),
                        authenticationProviderRead.classController.text.trim(),
                        authenticationProviderRead.phoneController.text.trim(),
                        authenticationProviderRead.rollController.text.trim(),
                        authenticationProviderRead.path,
                        authenticationProviderRead.studentIdController.text
                            .trim(),
                        true,
                        authenticationProviderRead.subjectController.text
                            .trim(),
                      );
                      if(authenticationProviderRead.userLogind == true){
                        authenticationProviderRead.numOfPages = 0;
                      }
                      authenticationProviderRead.clearControler();
                    },
                  ),

                  // SizedBox(height: 10),
                  // OauthWidget(image: 'Apple_logo.png', text: 'Apple'),
                  SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have Account?'),
                      TextButton(
                        onPressed: () {
                          // Navigator.pop(context);
                          authenticationProviderRead.authPageNow();
                          authenticationProviderRead.clearControler();
                        },
                        child: Text('Login'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // ),
      ),
    );
  }
}
