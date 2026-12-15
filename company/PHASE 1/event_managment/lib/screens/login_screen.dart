import 'package:event_managment/navigation/auth_gate.dart';
import 'package:event_managment/widgets/google_button.dart';
import 'package:event_managment/providers/login_provider.dart';
import 'package:event_managment/providers/sign_up_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  

  @override
  Widget build(BuildContext context) {
    final loginProviderRead = context.read<LoginProvider>();
        final signUpProviderRead = context.read<SignUpProvider>();


    return Scaffold(
      appBar: AppBar(
        title: Text(
          'LOGIN',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 10,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome',
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 80),

              Form(
                key: _form,
                child: Column(
                  children: [
                    TextFormField(
                      controller: loginProviderRead.mailController,
                      decoration: InputDecoration(
                        label: Text('Email'),
                        hintText: 'Enter Email',

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter mail';
                        } else if (!value.contains('@') ||
                            !value.contains('.')) {
                          return 'Please enter valid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25),

                    TextFormField(
                      controller: loginProviderRead.passwordController,
                      decoration: InputDecoration(
                        label: Text('Password'),
                        hintText: 'Enter Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'please confirm password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),

              ElevatedButton(
                onPressed: () async {
                  if (!_form.currentState!.validate()) return;
                  loginProviderRead.loginFunc(context);
                },
                child: Text('Login'),
              ),
              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have Account?"),
                  TextButton(
                    onPressed: () {
                      loginProviderRead.navigateToSignUp(context);
                    },
                    child: Text('Sign Up',),
                  ),
                ],
              ),
                GoogleButton(
                onPressed:
                 signUpProviderRead.isLoading
                    ? null
                    : 
                    () async {

                        final ok = await signUpProviderRead.googleSignIn();
                        if (ok && context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => AuthGate()),
                          );
                        } else if (context.mounted &&
                            signUpProviderRead.errorMessage != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(signUpProviderRead.errorMessage!),
                            ),
                          );
                        }
                      },
                      isloading: context.watch<SignUpProvider>().isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
