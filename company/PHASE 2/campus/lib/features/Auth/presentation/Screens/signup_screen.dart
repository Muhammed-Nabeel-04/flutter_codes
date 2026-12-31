import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/Core/utils/Validation/auth_validation.dart';
import 'package:campus/features/profile/presentation/widgets/custom_list_tile_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_segmented_button_widget.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_divider_widget.dart';
import 'package:campus/shared/widgets/custom_circleavathar.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_tiltle_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/o_auth_widget.dart';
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
      body: SafeArea(
        child: Center(
          // child: SingleChildScrollView(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsetsGeometry.all(20),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomTiltleWidget(
                      title: 'Create Account',
                      subTitle: 'Sign up to start your journey with Campus',
                    ),

                    const SizedBox(height: 30),

                    const CustomCircleavathar(onClick: true, calling: 'auth'),

                    Column(
                      children: [
                        // GestureDetector(
                        //   onTap: () => showModalBottomSheet(
                        //     showDragHandle: true,
                        //     context: context,
                        //     builder: (context) {
                        //       return SizedBox(
                        //         // decoration: BoxDecoration(color: Colors.grey),
                        //         height: authenticationProviderRead.imagePicked
                        //             ? 300
                        //             : 230,
                        //         width: double.infinity,
                        //         child: Padding(
                        //           padding: const EdgeInsets.all(8),
                        //           child: Column(
                        //             children: [
                        //               Text(
                        //                 'Profile Picture',
                        //                 style: TextStyle(
                        //                   fontSize: 25,
                        //                   fontWeight: FontWeight.bold,
                        //                 ),
                        //               ),
                        //               SizedBox(height: 30),
                        //               CustomListTileWidget(
                        //                 onTap: () => authenticationProviderRead
                        //                     .selfieImagePicker(),
                        //                 title: 'Camera',
                        //                 icon: Icons.camera,
                        //               ),
                        //               SizedBox(height: 10),
                        //               CustomListTileWidget(
                        //                 onTap: () => authenticationProviderRead
                        //                     .imagePicker(),
                        //                 title: 'Gallery',
                        //                 icon: Icons.image,
                        //               ),
                        //               SizedBox(height: 10),

                        //               if (authenticationProviderRead
                        //                   .imagePicked)
                        //                 CustomListTileWidget(
                        //                   onTap: () {
                        //                     authenticationProviderRead
                        //                         .clearProfileImage();
                        //                     debugPrint(
                        //                       authenticationProviderRead
                        //                           .imagePath
                        //                           .toString(),
                        //                     );
                        //                   },
                        //                   title: 'Delete',
                        //                   icon: Icons.delete,
                        //                 ),
                        //             ],
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //   ),
                        //   child: Stack(
                        //     // alignment: Alignment.bottomRight,
                        //     children: [
                        //       CircleAvatar(
                        //         backgroundColor: Colors.grey.shade300,
                        //         radius: 60,
                        //         backgroundImage:
                        //             authenticationProviderWatch.imagePicked
                        //             ? FileImage(
                        //                 authenticationProviderWatch.imagePath!,
                        //               )
                        //             : null,

                        //         child: !authenticationProviderWatch.imagePicked
                        //             ? Icon(
                        //                 Icons.person_outlined,
                        //                 size: 55,
                        //                 color: Theme.of(context).colorScheme.secondary,
                        //               )
                        //             : null,
                        //       ),
                        //       // Positioned( bottom: 5, right: 5,child: Icon(Icons.edit),)

                        //       Positioned(
                        //         bottom: 5,
                        //         right: 5,
                        //         child: CircleAvatar(
                        //           radius: 15,
                        //           backgroundColor: Colors.white70,
                        //           child: Icon(Icons.edit, size: 18),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        const SizedBox(height: 20),

                        const Row(
                          children: [SizedBox(width: 9), Text('Select Role')],
                        ),
                        CustomSegmentedButtonWidget(
                          selectedOption:
                              authenticationProviderWatch.selectedOption,
                          onChange: authenticationProviderRead.roleTile,
                        ),
                        const SizedBox(height: 15),

                        TextformfieldWidget(
                          controller:
                              authenticationProviderWatch.emailController,
                          label: 'Email',
                          hint: 'name@gmail.com',
                          validator: (value) =>
                              AuthValidation().emailValidation(value),
                        ),

                        const SizedBox(height: 20),

                        TextformfieldWidget(
                          controller:
                              authenticationProviderWatch.nameController,
                          label: 'Name',
                          hint: 'Enter Name',
                          validator: (value) =>
                              AuthValidation().nameValidator(value),
                        ),

                        const SizedBox(height: 20),
                        if (authenticationProviderRead.selectedOption == 1) ...[
                          TextformfieldWidget(
                            controller:
                                authenticationProviderWatch.studentIdController,
                            label: 'Student Id',
                            hint: 'Enter Id',
                            validator: (value) =>
                                AuthValidation().studentIdValidation(value),
                          ),
                        ],

                        Row(
                          children: [
                            // SizedBox(width: 10),
                            if (authenticationProviderRead.selectedOption ==
                                2) ...[
                              Expanded(
                                child: TextformfieldWidget(
                                  controller: authenticationProviderWatch
                                      .subjectController,
                                  label: 'Subject',
                                  hint: 'Enter Subject',
                                  validator: (value) =>
                                      AuthValidation().subjectValidation(value),
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],

                            if (authenticationProviderRead.selectedOption ==
                                    0 ||
                                authenticationProviderRead.selectedOption ==
                                    2) ...[
                              Expanded(
                                child: TextformfieldWidget(
                                  controller: authenticationProviderWatch
                                      .classController,
                                  label: 'Class',
                                  hint: 'Enter Class',
                                  validator: (value) =>
                                      AuthValidation().classValidation(value),
                                ),
                              ),
                              if (authenticationProviderRead.selectedOption !=
                                  2) ...[
                                const SizedBox(width: 10),
                              ],
                            ],

                            if (authenticationProviderRead.selectedOption ==
                                0) ...[
                              Expanded(
                                child: TextformfieldWidget(
                                  controller: authenticationProviderWatch
                                      .rollController,
                                  label: 'Roll',
                                  hint: 'Enter Roll no.',
                                  type: TextInputType.number,
                                  validator: (value) =>
                                      AuthValidation().rollValidation(value),
                                ),
                              ),
                            ],
                          ],
                        ),

                        // --------------------------------------------------------------------------------------------------------------------

                        //----------------------------------------------------------------------------------------
                        if (authenticationProviderRead.selectedOption == 0) ...[
                          // SizedBox(height: 20),
                          // TextformfieldWidget(
                          //   controller: authenticationProviderWatch
                          //       .usernameController,
                          //   label: 'Username',
                          //   hint: 'Enter Username',
                          //   validator: (value) =>
                          //       AuthValidation().userNameValidation(value),
                          // ),

                          const SizedBox(height: 20),
                          TextformfieldWidget(
                            controller:
                                authenticationProviderWatch.phoneController,
                            label: 'Phone',
                            hint: 'Enter Phone no.',
                            type: TextInputType.phone,
                            validator: (value) =>
                                AuthValidation().phoneValidation(value),
                          ),
                        ],
                        //-----------------------------------------------------------------------------------
                        const SizedBox(height: 20),
                        TextformfieldWidget(
                          controller:
                              authenticationProviderWatch.passwordController,
                          label: 'Password',
                          hint: 'Enter Password',
                          validator: (value) =>
                              AuthValidation().passwValidationSignUp(value),
                          sufixIcon: true,
                          show: authenticationProviderWatch.show,
                        ),

                        const SizedBox(height: 20),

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

                    const SizedBox(height: 20),

                    CustomButtonWidget(
                      text: authenticationProviderWatch.loginIsloading
                          ? null
                          : 'Sign Up',
                      onPressed: () async {
                        if (!authenticationProviderRead.imagePicked) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Please add image',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                          return;
                        }
                        if (!_form.currentState!.validate()) return;
                        await authenticationProviderRead.signUp(
                          context,
                          authenticationProviderRead.emailController.text
                              .trim(),
                          authenticationProviderRead.passwordController.text
                              .trim(),
                          authenticationProviderRead.usernameController.text
                              .trim(),
                          authenticationProviderRead
                              .groupValue[authenticationProviderRead
                              .selectedOption],
                          authenticationProviderRead.nameController.text.trim(),
                          authenticationProviderRead.classController.text
                              .trim(),
                          authenticationProviderRead.phoneController.text
                              .trim(),
                          authenticationProviderRead.rollController.text.trim(),
                          authenticationProviderRead.path,
                          authenticationProviderRead.studentIdController.text
                              .trim(),
                          true,
                          authenticationProviderRead.subjectController.text
                              .trim(),
                        );
                        if (authenticationProviderRead.userLogind == true) {
                          authenticationProviderRead.numOfPages = 0;
                        }
                        authenticationProviderRead.clearControler();
                      },
                    ),

                    const CustomDividerWidget(), // divider ------------- Or ----------------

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

                    // SizedBox(height: 10),
                    // OauthWidget(image: 'Apple_logo.png', text: 'Apple'),
                    const SizedBox(height: 3),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have Account?'),
                        TextButton(
                          onPressed: () {
                            // Navigator.pop(context);
                            authenticationProviderRead.authPageNow();
                            authenticationProviderRead.clearControler();
                          },
                          child: const Text('Login'),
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
      ),
    );
  }
}
