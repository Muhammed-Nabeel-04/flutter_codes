import 'package:campus/features/Auth/Screens/signup_screen.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/Auth/Widget/textformfield.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? Colors.black
          : const Color.fromARGB(255, 239, 250, 254),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Form(
              key: _form,
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.center,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/logo/school_logo.png',
                    height: 220,
                    width: 220,
                    color: Colors.blue,
                  ),
                  Text(
                    'Campus',
                    style: TextStyle(color: Colors.blue, fontSize: 40),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Welcome Back!',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                  ),
                  Text('Sign in to continue your journey with Campus'),
                  SizedBox(height: 50),

                  TextformfieldWidget(
                    controller: emailController,
                    label: 'Email',
                    hint: 'Enter Email',
                    validator: (value) =>
                        AuthValidation().emailValidation(value),
                  ),

                  SizedBox(height: 30),

                  TextformfieldWidget(
                    controller: passwordController,
                    label: 'Password',
                    hint: 'Enter Password',
                    validator: (value) =>
                        AuthValidation().passwValidation(value),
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
                        onPressed: () {},
                        child: Text('Forget Password?'),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  


                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: () {
                        if (!_form.currentState!.validate()) return;
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // SizedBox(
                  //   width: 300,
                  //   child: Expanded(
                  //     child: Row(children: [
                  //       Divider(), Text('or Continue with'), Divider()
                  //     ],),
                  //   ),
                  // ),


                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {

                      },
                      child: 
                      Image.asset('assets/logo/Google_logo.png', width: 25, height: 25,),
                    ),
                  ),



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
                        },
                        child: Text('Sign Up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
