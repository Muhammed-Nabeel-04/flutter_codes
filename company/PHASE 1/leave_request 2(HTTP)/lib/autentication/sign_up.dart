import 'package:go_router/go_router.dart';
import 'package:leave_request/autentication/authentication_repository.dart';
import 'package:material_ui/material_ui.dart';

class SignIn extends StatefulWidget {
  const new({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController conformPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sign up',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Form(
          key: formKey,
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 30),

                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person_outlined, size: 75),
                ),
                SizedBox(height: 80),
                TextFormField(
                  controller: mailController,
                  decoration: InputDecoration(
                    hintText: 'Enter Email',
                    label: Text('Email'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: 'Enter Password',
                    label: Text('Password'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  validator: (value) =>
                      passwordController.text != conformPasswordController.text
                      ? 'Password not match'
                      : null,
                  controller: conformPasswordController,
                  decoration: InputDecoration(
                    hintText: 'Confirm Password',
                    label: Text('Password'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 50),

                ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                    try {
                      final emailAddress = mailController.text.trim();
                      final String password = passwordController.text;
                     await AuthenticationRepository().signUp(
                        emailAddress: emailAddress,
                        password: password,
                      );
                      if (!context.mounted) return;
                      context.go('/formlist');
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
                  child: Text('Sign Up'),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have account? '),
                    GestureDetector(
                      child: Text(
                        ' Login',
                        style: TextStyle(color: Colors.blue),
                      ),
                      onTap: () => context.pushReplacement('/'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
