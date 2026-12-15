import 'package:campus/features/Auth/Screens/signup_screen.dart';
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

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? Colors.black
          : const Color.fromARGB(255, 245, 252, 255),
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
                'Welcome Back!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
              ),
              Text('Sign in to continue your journey with Campus'),
              SizedBox(height: 50),

              Textformfield(
                controller: emailController,
                label: 'Email',
                hint: 'Enter Email',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter Email';
                  }
                  final reg = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                  );
                  if (!reg.hasMatch(value.trim())) {
                    return 'Enter valid email';
                  }
                  return null;
                },
              ),

              
              // TextFormField(
              //   controller: emailController,
              //   decoration: InputDecoration(
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(30),
              //     ),
              //     label: Text('Email'),
              //     hint: Text('Enter Email'),
              //   ),
                // validator: (value) {
                //   if (value == null || value.isEmpty) {
                //     return 'Enter Email';
                //   }
                //   final reg = RegExp(
                //     r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                //   );
                //   if (!reg.hasMatch(value.trim())) {
                //     return 'Enter valid email';
                //   }
                //   return null;
                // },
              // ),
              SizedBox(height: 30),

              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  label: Text('Password'),
                  hint: Text('Enter Password'),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter Password';
                  }
                  if (value.trim().length < 6) {
                    return 'must be above 6';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),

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

              ElevatedButton(onPressed: () {}, child: Text('Login')),
            ],
          ),
        ),
      ),
    );
  }
}
