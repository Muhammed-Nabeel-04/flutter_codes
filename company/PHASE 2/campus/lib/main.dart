import 'package:campus/Core/Theme/theme.dart';
import 'package:campus/Core/Theme/theme_provider.dart';
import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/features/Auth/domain/Services/auth_gate.dart';
import 'package:campus/features/Auth/domain/entities/firebase_options.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_subject_screen_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/profile/presentation/controllers/providers/profile_screen_provider.dart';
import 'package:campus/shared/controllers/main_provider.dart';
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
        ChangeNotifierProvider(create: (_) => MainProvider()),
        ChangeNotifierProvider(create: (_) => AddClassScreenProvider()),
        ChangeNotifierProvider(create: (_) => AddSubjectScreenProvider()),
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
