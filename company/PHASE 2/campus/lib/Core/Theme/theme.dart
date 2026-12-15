// this page is not used
import 'package:material_ui/material_ui.dart';

class AppTheme{
  ThemeData lightTheme = ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          surface: Colors.white,
          onSurface: Colors.black,
          seedColor: Colors.white70,
          brightness: Brightness.light,
          primary: Colors.black,

          error: Colors.red,
        ),
      );

     ThemeData darkTheme = ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          surface: const Color.fromARGB(255, 21, 21, 21),
          onSurface: Colors.white,
          seedColor: Colors.white,
          brightness: Brightness.dark,
          primary: Colors.white,
          error: Colors.red,
        ),
      );
}