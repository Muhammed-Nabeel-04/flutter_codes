import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:test_app/home_provider.dart';
import 'package:test_app/home_scren.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<HomeProvider>(create: (_) => HomeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomeScren());
  }
}
