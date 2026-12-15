import 'package:event_managment/navigation/auth_gate.dart';
import 'package:event_managment/providers/login_provider.dart';
import 'package:event_managment/providers/booking_screen_provider.dart';
import 'package:event_managment/providers/my_tickets_provider.dart';
import 'package:event_managment/providers/sign_up_provider.dart';
import 'package:event_managment/providers/theme_provider.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'authentication/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GoogleSignIn.instance.initialize();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
        ChangeNotifierProvider(create: (_) => BookingScreenProvider()),
        ChangeNotifierProvider(create: (_) => MyTicketsProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: context.watch<ThemeProvider>().themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          surface: Colors.white,
          onSurface: Colors.black,
          seedColor: Colors.white70,
          brightness: Brightness.light,
          primary: Colors.black,

          error: Colors.red,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          surface: const Color.fromARGB(255, 21, 21, 21),
          onSurface: Colors.white,
          seedColor: Colors.white,
          brightness: Brightness.dark,
          primary: Colors.white,
          error: Colors.red,
        ),
      ),

      home: AuthGate(),
    );
  }
}
