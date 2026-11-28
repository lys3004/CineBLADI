import 'package:flutter/material.dart';

import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🖼️ Image avec léger zoom
          SizedBox.expand(
            child: Transform.scale(
              scale: 1.25,
              child: Image.asset('assets/images/films.png', fit: BoxFit.cover),
            ),
          ),

          // 🌑 Dégradé noir
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment(0.0, -3),
                colors: [
                  Color.fromRGBO(0, 0, 0, 5),
                  Color.fromRGBO(0, 0, 0, 0.8),
                  Colors.transparent,
                ],
                stops: [0.0, 0.4, 1.0],
              ),
            ),
          ),

          // 📄 Contenu centré
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Spacer(flex: 3),

                // 🎬 Logo
                Column(
                  children: [
                    Container(width: 120, height: 5, color: Colors.white70),
                    const SizedBox(height: 6),
                    const Text(
                      'CINE\nBLADI',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 3,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(width: 120, height: 5, color: Colors.white70),
                  ],
                ),

                const SizedBox(height: 54),

                // 📝 Texte de bienvenue
                const Text(
                  "Bienvenue sur CINEBLADI, la première application de vente de billets de cinéma en Algérie.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    height: 1.4,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.white,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                // 🔘 Bouton “Entrer”
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AuthScreen(), // Login
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                      padding: const EdgeInsets.symmetric(
                        vertical: 13,
                        horizontal: 60,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Entrer",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.white,
                            offset: Offset(0, 0),
                          ),
                          Shadow(
                            blurRadius: 20,
                            color: Colors.deepPurpleAccent,
                            offset: Offset(0, 0),
                          ),
                          Shadow(
                            blurRadius: 40,
                            color: Colors.deepPurpleAccent,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
