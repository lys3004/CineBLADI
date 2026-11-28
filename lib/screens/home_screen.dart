import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import 'search_screen.dart';
import 'parametre.dart';
import 'detailsfilm.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // 🔥 Home = index 0
  final FilmService _firebase = FilmService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title("• Programme de la semaine"),
            _filmSection("liste"),

            const SizedBox(height: 20),

            _title("• Nouveautés au cinéma", seeAll: true),
            _filmSection("nouveautes"),

            const SizedBox(height: 20),

            _title("• Prochainement"),
            _filmSection("prochainement"),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // ---------- BOTTOM NAV ----------
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withValues(alpha:0.4),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              if (index == _currentIndex) return;

              if (index == 0) {
                // Déjà sur Home
              }

              if (index == 1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                );
              }

              if (index == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              }
            },
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.purpleAccent,
            unselectedItemColor: Colors.white60,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: ""),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- APP BAR ----------------

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset("assets/images/films.png"),
      ),
      title: const Text(
        "CINE\nBLADI",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          height: 0.9,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
          color: Colors.white,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
      ],
    );
  }

  // ---------------- SECTIONS ----------------

  Widget _filmSection(String categorie) {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: _firebase.getFilms(categorie),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Aucun film pour le moment.",
              style: TextStyle(color: Colors.white70),
            ),
          );
        }

        return _horizontalList(snapshot.data!);
      },
    );
  }

  Widget _title(String text, {bool seeAll = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (seeAll)
            const Text(
              "Voir tout",
              style: TextStyle(color: Colors.purpleAccent, fontSize: 14),
            ),
        ],
      ),
    );
  }

  Widget _horizontalList(List<Map<String, dynamic>> films) {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: films.length,
        itemBuilder: (context, index) {
          final film = films[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FilmDetailScreen(film: film),
                ),
              );
            },
            child: Container(
              width: 150,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(film["image"]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
