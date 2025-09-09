import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:founder_familyshoutouts/pages/ShoutoutsMainPage.dart';
import 'package:founder_familyshoutouts/firebase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //firebase init
  await Firebase.initializeApp(options: firebaseOptions);

  // anonymouse sign-in
  await FirebaseAuth.instance.signInAnonymously();
  runApp(ShoutoutsApp());
}

class ShoutoutsApp extends StatelessWidget {
  const ShoutoutsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6c5CE7),
      ),
      home: const ShoutoutsMainPage(),
    );
  }
}
