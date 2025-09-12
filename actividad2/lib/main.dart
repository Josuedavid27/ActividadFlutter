import 'package:flutter/material.dart';
import 'package:actividad2/views/login.dart';

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Actividad',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101820),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF00B4D8), // Azul agua marina
          secondary: const Color(0xFF48CAE4),
          background: const Color(0xFF101820),
          surface: const Color(0xFF1A2636),
          error: Colors.redAccent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101820),
          foregroundColor: Color(0xFF00B4D8),
          elevation: 0,
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.bold, color: Color(0xFF00B4D8)),
          bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white70),
          bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1A2636),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          labelStyle: const TextStyle(color: Color(0xFF00B4D8)),
          prefixIconColor: const Color(0xFF00B4D8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00B4D8),
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            textStyle: const TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF1A2636),
          contentTextStyle: TextStyle(color: Color(0xFF00B4D8), fontFamily: 'Montserrat'),
        ),
      ),
      home: const Scaffold(
        body: LoginView(),
      ),
    );
  }
}
