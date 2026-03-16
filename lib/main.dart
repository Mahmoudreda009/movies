import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/screens/browse_screen.dart';
import 'package:movies/screens/dashboard_screen.dart';
import 'package:movies/screens/edit_profile_screen.dart';
import 'package:movies/screens/forget%20_password_screen.dart';
import 'package:movies/screens/home_screen.dart';
import 'package:movies/screens/login_screen.dart';
import 'package:movies/screens/movies_details_screen.dart';
import 'package:movies/screens/onboarding_screen.dart';
import 'package:movies/screens/profile_screen.dart';
import 'package:movies/screens/register_screen.dart';
import 'package:movies/screens/search_screen.dart';
import 'package:movies/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyB0v0i3RuZ4dGVE0Es29SoCQHSHuCW0gTo",
      appId: "1:797093732588:android:5f46af8f9ab5377a1fc5c9",
      messagingSenderId: "",
      projectId: "flutter-course-d2185",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: SplashScreen(),
    );
  }
}

