import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Screens/forget_pass_screen.dart';
import 'package:campus/features/Auth/Screens/signup_screen.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/Auth/Widget/auth_button_widget.dart';
import 'package:campus/features/Auth/Widget/o_auth_widget.dart';
import 'package:campus/features/Auth/Widget/textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool rememberMe = false;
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
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/logo/school_logo.png',
                      height: 190,
                      width: 190,
                      color: Colors.blue,
                    ),
                    Text(
                      'Campus',
                      style: TextStyle(color: Colors.blue, fontSize: 40),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Welcome Back!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                      ),
                    ),
                    Text('Sign in to continue your journey with Campus'),
                    SizedBox(height: 50),

                    TextformfieldWidget(
                      controller: authenticationProviderWatch.emailController,
                      label: 'Eg:- name@gmail.com',
                      show: true,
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
                          AuthValidation().passwValidation(value),
                      sufixIcon: true,
                      show: false,
                    ),

                    SizedBox(height: 4),

                    Row(
                      children: [
                        // Checkbox(value: rememberMe, onChanged: (value){
                        //    setState(() {
                        //      rememberMe = !rememberMe;
                        //    });
                        // })
                        Spacer(),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ForgetPassScreen(),
                              ),
                            );
                          },
                          child: Text('Forget Password?'),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    AuthButtonWidget(
                      text: authenticationProviderWatch.loginIsloading ? null : 'Login',
                      onPressed: () async {
                        if (!_form.currentState!.validate()) return;
                        await authenticationProviderRead.login(
                          context,
                          authenticationProviderRead.emailController.text
                              .trim(),
                          authenticationProviderRead.passwordController.text
                              .trim(),
                        );
                        authenticationProviderRead.clearControler();
                      },
                    ),

                    SizedBox(height: 10),
                    Divider(),
                    SizedBox(height: 10),

                    OauthWidget(
                      image: authenticationProviderWatch.googleIsloading ? null : 'Google_logo.png',
                      text: 'Google',
                      onPressed: () {
                        authenticationProviderRead.googleLogin(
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
                        Text('Dont have Account?'),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SignupScreen()),
                            );
                            authenticationProviderRead.clearControler();
                          },
                          child: Text('Sign Up'),
                        ),
                      ],
                    ),
                    SizedBox(height: 100),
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
