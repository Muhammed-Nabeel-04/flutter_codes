import 'package:event_managment/booking_screen.dart';
import 'package:event_managment/dummy_data.dart';
import 'package:event_managment/event_details_screen.dart';
import 'package:event_managment/login_provider.dart';
import 'package:event_managment/sign_up_provider.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GoogleSignIn.instance.initialize();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(debugShowCheckedModeBanner: false, home: AuthGate());
    final event = dummyTicket[1];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BookingScreen(event: event),
    );
  }
}
