import 'package:chat_app/auth_gate.dart';
import 'package:chat_app/login_provider.dart';
import 'package:chat_app/login_screen.dart';
import 'package:chat_app/sign_up_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

void main() async{
WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
runApp(MultiProvider(providers: [
  ChangeNotifierProvider(create: (_)=> LoginProvider()),
    ChangeNotifierProvider(create: (_)=> SignUpProvider())

],
child: const MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: const LoginScreen(),
      home: const AuthGate(),
    );
  }
}
