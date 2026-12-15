import 'package:event_managment/navigation/auth_gate.dart';
import 'package:event_managment/widgets/google_button.dart';
import 'package:event_managment/providers/sign_up_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    final form = GlobalKey<FormState>();
    final signUpProviderRead = context.read<SignUpProvider>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'SIGN UP',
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
                'Create Account',
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 80),

              Form(
                key: form,
                child: Column(
                  children: [
                    TextFormField(
                      controller: signUpProviderRead.mailController,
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
                      controller: signUpProviderRead.passController,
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

                    TextFormField(
                      controller: signUpProviderRead.confirmPassController,
                      decoration: InputDecoration(
                        label: Text('Confirm Password'),
                        hintText: 'Enter Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'please confirm password';
                        } else if (value !=
                            signUpProviderRead.passController.text.trim()) {
                          return 'password do not match';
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
                  if (!form.currentState!.validate()) return;
                  signUpProviderRead.signUp(context);
                },
                child: Text('SignUp'),
              ),
              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have Account?"),
                  TextButton(
                    onPressed: () {
                      signUpProviderRead.navigateToLogin(context);
                    },
                    child: Text('Login'),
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
