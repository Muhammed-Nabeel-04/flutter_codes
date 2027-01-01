// this page is not used
import 'package:material_ui/material_ui.dart';

class AppTheme {
  ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    // brightness: Brightness.light,
    // appBarTheme: const AppBarTheme(
    //   centerTitle: true,
    //   elevation: 5,
    //   scrolledUnderElevation: 0,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadiusGeometry.only(
    //       bottomLeft: Radius.circular(16),
    //       bottomRight: Radius.circular(16),
    //     ),
    //   ),
    // ),
    colorScheme: ColorScheme.fromSeed(
      surface: const Color(0xFFEEEEEE),
      onSurface: Colors.grey.shade800,
      seedColor: Colors.teal,
      brightness: Brightness.light,
      primary: Colors.black,
      secondary: Colors.teal.shade400,
      onSecondary: Colors.white,
      error: Colors.red,
    ),
  );

  ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    // brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      surface: const Color(0xFF121212),
      onSurface: Colors.white,
      seedColor: Colors.teal,
      brightness: Brightness.dark,
      primary: Colors.white,
      onPrimary: Colors.black,
      secondary: Colors.teal.shade400,
      error: Colors.red,
    ),
  );
}
