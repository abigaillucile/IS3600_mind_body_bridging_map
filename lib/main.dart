// lib/main.dart
import 'package:flutter/material.dart';
import 'package:attempt1/homepage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:attempt1/services/progress_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Ensure we always have a user (anonymous for now).
  final auth = FirebaseAuth.instance;
  if (auth.currentUser == null) {
    await auth.signInAnonymously();
  }

  // ✅ Initialize ProgressService so Day/Mapping gating has data immediately.
  await ProgressService.instance.init();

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
      // theme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: const ColorScheme(
      //     brightness: Brightness.light,
      //     primary: Color(0xFF4682B4),
      //     onPrimary: Color(0xFF4682B4),
      //     primaryContainer: Color(0xFF1F4466),
      //     onPrimaryContainer: Colors.white,
      //     secondary: Color(0xFF4A89B3),
      //     onSecondary: Colors.white,
      //     surface: Colors.white,
      //     onSurface: Colors.black,
      //     error: Colors.red,
      //     onError: Colors.white,
      //   ),
      // ),
      home: const MyHomePage(title: 'Home'),
    );
  }
}

