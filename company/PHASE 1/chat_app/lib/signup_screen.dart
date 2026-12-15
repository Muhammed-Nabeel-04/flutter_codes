import 'dart:io';
import 'package:chat_app/data_model.dart';
import 'package:chat_app/provider/sign_up_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final signUpProviderRead = context.read<SignUpProvider>();
    final signUpProviderWatch = context.watch<SignUpProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SIGN UP',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 10,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _form,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Create Account',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 25),
        
                
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        signUpProviderRead.imagePcker();
                        // field.didChange(imagePathinModel);
                      },
                      child: CircleAvatar(
                        radius: 70,
                        backgroundColor: imagePathinModel == null
                            ? Colors.grey
                            : null,
                        backgroundImage: imagePathinModel != null
                            ? FileImage(File(imagePathinModel!))
                            : null,
                      ),
                    ),
                
                  ],
                  
                ),
                SizedBox(height: 50),
                TextFormField(
                  controller: signUpProviderWatch.emailController,
                  decoration: InputDecoration(
                    label: Text('Email'),
                    hintText: 'Enter Email',
        
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please confirm password';
                    } else if (!value.contains('@') || !value.contains('.')) {
                      return 'Wrong mail format';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: signUpProviderWatch.passwordController,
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
                    } else if (value.length < 6) {
                      return 'password must be above 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
        
                TextFormField(
                  controller: signUpProviderWatch.confirmPasswordController,
                  decoration: InputDecoration(
                    label: Text('Confirm Password'),
                    hintText: 'Enter Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please comfirm password';
                    } else if (value.length < 6) {
                      return 'password must be above 6 characters';
                    } else if (value !=
                        signUpProviderRead.passwordController.text.trim()) {
                      return 'Password do not match';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
        
                TextFormField(
                  controller: signUpProviderWatch.usenameController,
                  decoration: InputDecoration(
                    label: Text('Username'),
                    hintText: 'Enter Username',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please Enter username';
                    } else if (value.length < 4) {
                      return 'username must be above 4 characters';
                    }
                    return null;
                  },
                ),
        
                SizedBox(height: 25),
        
                RadioGroup(
                  groupValue: signUpProviderRead.radioValue,
                  onChanged: (value) {
                    setState(() {
                      signUpProviderRead.radioValue = value!;
                    });
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: RadioListTile(
                          value: 'Customer',
                          title: Text('Customer'),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile(
                          value: 'Agent',
                          title: Text('Agent'),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40),
        
                ElevatedButton(
                  onPressed: () async {
                    if (!_form.currentState!.validate()) return;
        
                    context.read<SignUpProvider>().signInFunc(context);
                    
                  },
                  child: Text('SIGN UP'),
                ),
                SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
