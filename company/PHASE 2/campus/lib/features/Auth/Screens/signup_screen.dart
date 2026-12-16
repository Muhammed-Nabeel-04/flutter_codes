import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/Auth/Widget/textformfield.dart';
import 'package:material_ui/material_ui.dart';

class SignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();

  final _form = GlobalKey<FormState>();
  

  @override
  Widget build(BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
       backgroundColor: isDark
          ? Colors.black
          : const Color.fromARGB(255, 239, 250, 254),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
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
                'Create Account',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
              ),
              SizedBox(height: 30),

              TextformfieldWidget(
                controller: emailController,
                label: 'Email',
                hint: 'Enter Email',
                validator: (value) => AuthValidation().emailValidation(value),
              ),

              SizedBox(height: 20),

              TextformfieldWidget(
                controller: passwordController,
                label: 'Password',
                hint: 'Enter Password',
                validator: (value) =>
                    AuthValidation().passwValidationSignUp(value),
              ),

              SizedBox(height: 20),

              TextformfieldWidget(
                controller: confirmPasswordController,
                label: 'Password',
                hint: 'Confirm Password',
                validator: (value) => AuthValidation().confirmPasswValidation(
                  value,
                  passwordController.text.trim(),
                ),
              ),

              SizedBox(height: 20),

              TextformfieldWidget(
                controller: usernameController,
                label: 'Username',
                hint: 'Enter Username',
                validator: (value) => AuthValidation().userName(value),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have Account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Login'),
                  ),
                ],
              ),

              ElevatedButton(onPressed: () {
                if(!_form.currentState!.validate()) return;
              }, child: Text('Sign Up')),
            ],
          ),
        ),
      ),
    );
  }
}
