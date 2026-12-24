import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/Core/utils/Validation/auth_validation.dart';
import 'package:campus/shared/widgets/custom_button_widget.dart';
import 'package:campus/shared/widgets/textformfield_widget.dart';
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

    // final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // backgroundColor: isDark
      //     ? Colors.black
      //     :  const Color.fromARGB(255, 238, 238, 238),
      appBar: AppBar(
        automaticallyImplyLeading: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              padding: EdgeInsets.all(0),
              // backgroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, size: 20),
          ),
        ),
        // backgroundColor: isDark
        //     ? Colors.black
        //     : const Color.fromARGB(255, 238, 238, 238),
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
                label: 'Email',
                hint: 'name@gmail.com',
                validator: (value) => AuthValidation().emailValidation(value),
              ),
              SizedBox(height: 20),
              CustomButtonWidget(
                text: authenticationProviderWatch.forgetPassloading ? null : 'Send reset link',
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
