import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Validation/auth_validation.dart';
import 'package:campus/features/Auth/Widget/auth_button_widget.dart';
import 'package:campus/features/Auth/Widget/textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ForgetPassScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgetPassScreen> createState() => _ForgetPassScreenState();
}

class _ForgetPassScreenState extends State<ForgetPassScreen> {
  final _form = GlobalKey<FormState>();

  //   @override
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
    final authenticationProviderWatch = context.watch<AuthenticationProvider>();
    final authenticationProviderRead = context.read<AuthenticationProvider>();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? Colors.black
          : const Color.fromARGB(255, 239, 250, 254),
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: isDark
            ? Colors.black
            : const Color.fromARGB(255, 239, 250, 254),
        // title: Text('Forget Password'),
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Form(
          key: _form,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Forget Password', style: TextStyle(fontSize: 30)),
              SizedBox(height: 15),

              Flexible(
                child: Text(
                  '⦿  Type your registered email below. \n'
                  '⦿  we’ll email you a link to set a new password. \n'
                  '⦿  Don’t see it? Be sure to check your spam folder.',
                ),
              ),
              SizedBox(height: 40),

              TextformfieldWidget(
                controller: authenticationProviderWatch.forgetPasswController,
                label: 'Eg:- name@gmail.com',
                hint: 'Email',
                validator: (value) => AuthValidation().emailValidation(value),
              ),
              SizedBox(height: 20),
              AuthButtonWidget(
                text: 'Send reset link',
                onPressed: () {
                  if (!_form.currentState!.validate()) return;
                  authenticationProviderRead.forgetPassword(context);
                  
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
