import 'package:flutter/material.dart';
import 'selectcinema.dart';
import 'selectSeance.dart';
import 'Siege.dart';

class AchatScreen extends StatefulWidget {
  final Map<String, dynamic> film;

  const AchatScreen({super.key, required this.film});

  @override
  State<AchatScreen> createState() => _AchatScreenState();
}

class _AchatScreenState extends State<AchatScreen> {
  Map<String, dynamic>? selectedCinema;
  Map<String, dynamic>? selectedSeance;

  bool get canGoNext => selectedCinema != null && selectedSeance != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- HEADER + STEPPER ----------------
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  _stepCircle(1, true),
                  _stepCircle(2, selectedCinema != null),
                  _stepCircle(3, selectedSeance != null),
                  _stepCircle(4, false),
                ],
              ),

              const SizedBox(height: 10),

              // ---------------- FILM CARD ----------------
              _filmCard(),

              const SizedBox(height: 20),

              const Text(
                "Vous devez sélectionner les champs obligatoires (*)\npour accéder à la page de paiement.",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),

              const SizedBox(height: 20),

              // ---------------- CINÉMA ----------------
              _optionButton(
                label: selectedCinema == null
                    ? "Choisissez un cinéma *"
                    : "${selectedCinema!["nom"]}",
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CinemaSelection(film: widget.film),
                    ),
                  );

                  if (result != null) {
                    setState(() {
                      selectedCinema = result;
                      selectedSeance = null; // reset si cinéma change
                    });
                  }
                },
              ),

              const SizedBox(height: 12),

              // ---------------- SÉANCE ----------------
              _optionButton(
                label: selectedSeance == null
                    ? "Sélectionnez une séance *"
                    : "${selectedSeance!["date"]} • ${selectedSeance!["heure"]}",
                onTap: selectedCinema == null
                    ? null
                    : () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeanceSelection(
                        film: widget.film,
                        cinema: selectedCinema!,
                      ),
                    ),
                  );

                  if (result != null) {
                    setState(() => selectedSeance = result);
                  }
                },
              ),

              const SizedBox(height: 12),

              // ---------------- SNACKS (optionnel) ----------------
              _optionButton(
                label: "Snacks & Boissons",
                onTap: () {},
              ),

              const SizedBox(height: 30),

              // ---------------- SUIVANT -> SIEGES ----------------
              GestureDetector(
                onTap: canGoNext
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SiegePage(
                        film: widget.film,
                        cinema: selectedCinema!,
                        seance: selectedSeance!,
                      ),
                    ),
                  );
                }
                    : null,
                child: Opacity(
                  opacity: canGoNext ? 1 : 0.4,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.purpleAccent,
                    ),
                    child: const Center(
                      child: Text(
                        "Suivant",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- widgets ----------
  Widget _stepCircle(int number, bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.purpleAccent : Colors.white10,
      ),
      child: Text(
        "$number",
        style: TextStyle(
          color: active ? Colors.white : Colors.white70,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _filmCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              widget.film["image"],
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.film["titre"],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.film["studio"] ?? "",
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionButton({required String label, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: onTap == null ? 0.4 : 1,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.purpleAccent, width: 1.8),
            color: Colors.black,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  size: 18, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
