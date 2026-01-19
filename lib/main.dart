// lib/main.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/steps_overview_page.dart';
// ⛔ Firebase imports no longer needed
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'firebase_options.dart';
import 'package:attempt1/services/progress_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ⛔ Firebase initialization and anonymous auth removed
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // // Ensure we always have a user (anonymous for now).
  // final auth = FirebaseAuth.instance;
  // if (auth.currentUser == null) {
  //   await auth.signInAnonymously();
  // }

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
      home: const StepsOverviewPage(),
    );
  }
}
