import 'package:firebase_core/firebase_core.dart';
import 'package:leave_request_manager/firebase_options.dart';
import 'package:leave_request_manager/form_list_provider.dart';
import 'package:leave_request_manager/manager_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';


Future<void> main() async{  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => FormListProvider())
  ],
  child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      home: ManagerList(),
    );
  }
}
