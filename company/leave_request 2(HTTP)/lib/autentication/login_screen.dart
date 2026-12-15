import 'package:go_router/go_router.dart';
import 'package:leave_request/autentication/authentication_repository.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Login',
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
        child: Center(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 30),

              CircleAvatar(
                radius: 90,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person_outlined, size: 100),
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
              SizedBox(height: 50),
              ElevatedButton(
                onPressed: () async {
                  final String emailAddress = mailController.text.trim();
                  final String password = passwordController.text.trim();
                  try {
                   await AuthenticationRepository().login(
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
                child: Text('Login'),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('new User? '),
                  GestureDetector(
                    child: Text(
                      ' Sign in',
                      style: TextStyle(color: Colors.blue),
                    ),
                    onTap: () => context.pushReplacement('/signin'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
