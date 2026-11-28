import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Firebase options
import 'firebase_options.dart';

// Tous les écrans
import 'screens/start_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/detailsfilm.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🔥 HOME PAR DÉFAUT
      home: const WelcomeScreen(),

      // 🔥 ROUTES SIMPLES QUI FONCTIONNENT
      routes: {
        "/start": (context) => const StartScreen(),
        "/welcome": (context) => const WelcomeScreen(),
        "/login": (context) => const AuthScreen(),      // login
        "/register": (context) => const RegisterScreen(),
        "/home": (context) => const HomeScreen(),
        "/search": (context) => const SearchScreen(),
      },
    );
  }
}
