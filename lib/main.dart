// lib/main.dart
import 'package:flutter/material.dart';
import 'package:attempt1/homepage.dart'; 
import 'data/firebase_bootstrap.dart';


void main() async {
  await FirebaseBootstrap.init();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'admApp',
      theme: ThemeData(
        // This is the theme of your application.
        useMaterial3: true,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF4682B4),
          onPrimary: Color(0xFF4682B4),
          primaryContainer: Color(0xFF1F4466),
          onPrimaryContainer: Colors.white,
          secondary: Color(0xFF4A89B3),
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
          error: Colors.red,
          onError: Colors.white,
        ),
      ),
      home: const MyHomePage(title: 'Home'),
    );
  }
}
