import 'package:attendance_check_in/home.dart';
import 'package:attendance_check_in/providers/selfie_provider.dart';
import 'package:attendance_check_in/providers/home_provider.dart';
import 'package:attendance_check_in/providers/location_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_)=> HomeProvider()),
    ChangeNotifierProvider(create: (_)=> LocationProvider()),
        ChangeNotifierProvider(create: (_)=> SelfieProvider())

  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      home: const Home(),
    );
  }
}
