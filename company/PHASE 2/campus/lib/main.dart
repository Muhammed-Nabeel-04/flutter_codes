import 'package:campus/Core/Theme/theme.dart';
import 'package:campus/Core/Theme/theme_provider.dart';
import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/Services/auth_gate.dart';
import 'package:campus/features/Auth/Services/firebase_options.dart';
import 'package:campus/features/Home/providers/home_screen_provider.dart';
import 'package:campus/features/profile/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/screens/profile_fill_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GoogleSignIn.instance.initialize();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthenticationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
        ChangeNotifierProvider(create: (_) => ProfileFillScreenProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // themeMode: ThemeMode.dark,
      themeMode: context.watch<ThemeProvider>().themeMode,
      theme: AppTheme().lightTheme,
      darkTheme: AppTheme().darkTheme,

      home: AuthGate(),
      // home: ProfileFillScreen(),
    );
  }
}
