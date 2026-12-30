// this page is not used
import 'package:material_ui/material_ui.dart';

class AppTheme {
  ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    // brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(30),
      ),
    ),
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
