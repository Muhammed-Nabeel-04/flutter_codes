import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/presentation/Screens/forget_pass_screen.dart';
import 'package:campus/Core/utils/Validation/auth_validation.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_divider_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/custom_tiltle_widget.dart';
import 'package:campus/features/Auth/presentation/Widget/o_auth_widget.dart';
import 'package:campus/shared/widgets/textformfield_widget.dart';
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
      // backgroundColor: isDark
      //     ? Colors.black
      //     :  const Color.fromARGB(255, 238, 238, 238),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsetsGeometry.all(20),
              child: Form(
                key: _form,
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Image.asset(
                    //   'assets/logo/school_logo.png',
                    //   height: 100,
                    //   width: 100,
                    //   color: Colors.black,
                    // ),
                    // Text(
                    //   'Campus',
                    //   style: TextStyle(color: Colors.blue, fontSize: 40),
                    // ),
                    const SizedBox(height: 20),
                    const CustomTiltleWidget(
                      title: 'Welcome Back!',
                      subTitle: 'Sign in to continue your journey with Campus',
                    ), // tiltle 'Welcome'
                    const SizedBox(height: 60),

                    TextformfieldWidget(
                      controller: authenticationProviderWatch.emailController,
                      label: 'Email',
                      show: true,
                      hint: 'name@gmail.com',
                      validator: (value) =>
                          AuthValidation().emailValidation(value),
                    ),

                    const SizedBox(height: 20),

                    TextformfieldWidget(
                      controller:
                          authenticationProviderWatch.passwordController,
                      label: 'Password',
                      hint: 'Enter Password',
                      validator: (value) =>
                          AuthValidation().passwValidation(value),
                      sufixIcon: true,
                      show: authenticationProviderWatch.show,
                    ),

                    const SizedBox(height: 5),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Checkbox(value: rememberMe, onChanged: (value){
                        //    setState(() {
                        //      rememberMe = !rememberMe;
                        //    });
                        // })

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const ForgetPassScreen(title: 'Forget'),
                              ),
                            );
                            authenticationProviderRead.clearControler();
                          },
                          child: Text(
                            'Forget Password?',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    CustomButtonWidget(
                      text: authenticationProviderWatch.loginIsloading
                          ? null
                          : 'Login',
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

                    const CustomDividerWidget(), // divider ------------- Or ----------------

                    OauthWidget(
                      image: authenticationProviderWatch.googleIsloading
                          ? null
                          : 'Google_logo.png',
                      text: 'Google',
                      onPressed: () {
                        authenticationProviderRead.googleLogin(
                          context,
                          null,
                          // authenticationProviderRead.groupValue,
                        );
                        authenticationProviderRead.clearControler();
                      },
                    ),
                    // SizedBox(height: 10),
                    // OauthWidget(image: 'Apple_logo.png', text: 'Apple'),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Dont have Account?'),
                        Padding(
                          padding: const EdgeInsets.all(0),
                          child: TextButton(
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (_) => SignupScreen(),
                              //   ),
                              // );
                              authenticationProviderRead.authPageNow();

                              authenticationProviderRead.clearControler();
                            },
                            child: const Text('Sign Up'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 100),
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
