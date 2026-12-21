import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/profile/validation/profile_validation.dart';
import 'package:campus/features/profile/widgets/custom_list_tile_widget.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/Auth/Widget/custom_divider_widget.dart';
import 'package:campus/features/Auth/Widget/custom_tiltle_widget.dart';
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
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(height: 20,),
                // Image.asset(
                //   'assets/logo/school_logo.png',
                //   height: 100,
                //   width: 100,
                //   color: Colors.blue,
                // ),
                // Text(
                //   'Campus',
                //   style: TextStyle(color: Colors.blue, fontSize: 30),
                // ),
                // SizedBox(height: 20),
                CustomTiltleWidget(
                  title: 'Create Account',
                  subTitle: 'Sign up to start your journey with Campus',
                ), // tiltle 'Welcome'
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () => showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return SizedBox(
                        // decoration: BoxDecoration(color: Colors.grey),
                        height: authenticationProviderRead.imagePicked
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
                                onTap: () => authenticationProviderRead
                                    .selfieImagePicker(),
                                title: 'Camera',
                                icon: Icons.camera,
                              ),
                              SizedBox(height: 10),
                              CustomListTileWidget(
                                onTap: () =>
                                    authenticationProviderRead.imagePicker(),
                                title: 'Gallery',
                                icon: Icons.image,
                              ),
                              SizedBox(height: 10),
      
                              if (authenticationProviderRead.imagePicked)
                                CustomListTileWidget(
                                  onTap: () {
                                    authenticationProviderRead
                                        .clearProfileImage();
                                    debugPrint(
                                      authenticationProviderRead.imagePath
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
                                authenticationProviderWatch.imagePath!,
                              )
                            : null,
      
                        child: !authenticationProviderWatch.imagePicked
                            ? Icon(Icons.person_outlined, size: 55)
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
      
                SizedBox(height: 20),
      
                Container(
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(16)),
                  // color: Colors.grey,
                  height: 350,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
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
                                authenticationProviderWatch.passwordController,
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
                            label: 'Password',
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
                            
                          SizedBox(height: 20),
                            
                          TextformfieldWidget(
                            controller:
                                authenticationProviderWatch.usernameController,
                            label: 'Username',
                            hint: 'Enter Username',
                            validator: (value) =>
                                AuthValidation().userName(value),
                          ),
                                                    SizedBox(height: 20),


                          TextformfieldWidget(
                    controller: authenticationProviderWatch.nameController,
                    label: 'Name',
                    hint: 'Enter Name',
                    validator: (value) =>
                        ProfileValidation().nameValidator(value),
                  ),
                  SizedBox(height: 20),
                  TextformfieldWidget(
                    controller: authenticationProviderWatch.classController,
                    label: 'Class',
                    hint: 'Enter class',
                    validator: (value) =>
                        ProfileValidation().classValidation(value),
                  ),
                  SizedBox(height: 20),

                  TextformfieldWidget(
                    controller: authenticationProviderWatch.rollController,
                    label: 'Roll',
                    hint: 'Enter Roll no.',
                    validator: (value) =>
                        ProfileValidation().rollValidation(value),
                  ),
                  SizedBox(height: 20),
                  TextformfieldWidget(
                    controller: authenticationProviderWatch.phoneController,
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
      
                SizedBox(height: 5),
      
                RadioGroup(
                  groupValue: authenticationProviderWatch.groupValue,
                  onChanged: (value) {
                    authenticationProviderRead.roleTile(value);
                  },
                  child: SizedBox(
                    height: 60,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: RadioListTile(
                                value: 'student',
                                title: Text('Student'),
                              ),
                            ),
                            Expanded(
                              child: RadioListTile(
                                value: 'parent',
                                title: Text('Parent'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
      
                SizedBox(height: 5),
      
                CustomButtonWidget(
                  text: authenticationProviderWatch.loginIsloading
                      ? null
                      : 'Sign Up',
                  onPressed: () async {
                    if (!_form.currentState!.validate()) return;
                    await authenticationProviderRead.signUp(
                      context,
                      authenticationProviderRead.emailController.text.trim(),
                      authenticationProviderRead.passwordController.text
                          .trim(),
                      authenticationProviderRead
                          .confirmPasswordController
                          .text
                          .trim(),
                      authenticationProviderRead.usernameController.text
                          .trim(),
                      authenticationProviderRead.groupValue,
                    );
                    authenticationProviderRead.clearControler();
                  },
                ),
      
                CustomDividerWidget(), // divider ------------- Or ----------------
                OauthWidget(
                  image: authenticationProviderWatch.googleIsloading
                      ? null
                      : 'Google_logo.png',
                  text: 'Google',
                  onPressed: () async {
                    await authenticationProviderRead.googleLogin(
                      context,
                      authenticationProviderRead.groupValue,
                    );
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
        // ),
      ),
    );
  }
}
