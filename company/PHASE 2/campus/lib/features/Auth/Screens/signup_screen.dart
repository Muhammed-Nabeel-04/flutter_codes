import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/Auth/Widget/auth_button_widget.dart';
import 'package:campus/features/Auth/Widget/o_auth_widget.dart';
import 'package:campus/features/Auth/Widget/textformfield_widget.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authenticationProviderWatch = context.watch<AuthenticationProvider>();
    final authenticationProviderRead = context.read<AuthenticationProvider>();

    return Scaffold(
      backgroundColor: isDark
          ? Colors.black
          : const Color.fromARGB(255, 239, 250, 254),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // SizedBox(height: 20,),
                    Image.asset(
                      'assets/logo/school_logo.png',
                      height: 100,
                      width: 100,
                      color: Colors.blue,
                    ),
                    Text(
                      'Campus',
                      style: TextStyle(color: Colors.blue, fontSize: 30),
                    ),
                    SizedBox(height: 10),
                    // Text(
                    //   'Create Account',
                    //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    // ),
                    SizedBox(height: 20),

                    TextformfieldWidget(
                      controller: authenticationProviderWatch.emailController,
                      label: 'Eg:- name@gmail.com',
                      hint: 'Enter Email',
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
                      controller:
                          authenticationProviderWatch.confirmPasswordController,
                      label: 'Confirm Password',
                      hint: 'Password',
                      validator: (value) =>
                          AuthValidation().confirmPasswValidation(
                            value,
                            authenticationProviderWatch.passwordController.text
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
                      validator: (value) => AuthValidation().userName(value),
                    ),

                    RadioGroup(
                      groupValue: authenticationProviderWatch.groupValue,
                      onChanged: (value) {
                        authenticationProviderRead.roleTile(value);
                      },
                      child: SizedBox(
                        height: 100,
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

                            Expanded(
                              child: RadioListTile(
                                value: 'teacher',
                                title: Text('Teacher'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    AuthButtonWidget(
                      text: authenticationProviderWatch.loginIsloading
                          ? null
                          : 'Sign Up',
                      onPressed: () async {
                        if (!_form.currentState!.validate()) return;
                        await authenticationProviderRead.signUp(
                          context,
                          authenticationProviderRead.emailController.text
                              .trim(),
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

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.3,
                         child: Divider(height: 40,)),
                        Text('   Or   '),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.3,
                         child: Divider(height: 40,)),
                      ],
                    ),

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
                    SizedBox(height: 10),
                    OauthWidget(image: 'Apple_logo.png', text: 'Apple'),

                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have Account?'),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            authenticationProviderRead.clearControler();
                          },
                          child: Text('Login'),
                        ),
                      ],
                    ),
                    // SizedBox(height: 100),
                    // Spacer()
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
