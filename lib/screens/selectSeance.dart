import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SeanceSelection extends StatefulWidget {
  final Map<String, dynamic> film;
  final Map<String, dynamic> cinema;

  const SeanceSelection({
    super.key,
    required this.film,
    required this.cinema,
  });

  @override
  State<SeanceSelection> createState() => _SeanceSelectionState();
}

class _SeanceSelectionState extends State<SeanceSelection> {
  bool loading = true;

  Map<String, List<String>> seances = {};
  String? selectedDate;
  String? selectedTime;

  @override
  void initState() {
    super.initState();
    _loadSeances();
  }

  Future<void> _loadSeances() async {
    final filmId = widget.film["docId"];
    final cinemaId = widget.cinema["docId"];

    final doc = await FirebaseFirestore.instance
        .collection("films")
        .doc("Programme")
        .collection("liste")
        .doc(filmId)
        .collection("cinemas")
        .doc(cinemaId)
        .get();

    if (!doc.exists) {
      setState(() => loading = false);
      return;
    }

    final data = doc.data() as Map<String, dynamic>;

    final raw = data["seances"] ?? {};

    final Map<String, List<String>> converted = {};
    raw.forEach((key, value) {
      converted[key] = List<String>.from(value)..sort();
    });

    setState(() {
      seances = converted;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Choisissez une séance",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: loading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.purpleAccent),
      )
          : seances.isEmpty
          ? const Center(
        child: Text(
          "Aucune séance disponible",
          style: TextStyle(color: Colors.white70),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- CINÉMA ----------------
            Text(
              widget.cinema["nom"],
              style: const TextStyle(
                color: Colors.purpleAccent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // ---------------- DATE ----------------
            const Text(
              "Choisissez une date *",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: seances.keys.length,
                itemBuilder: (_, index) {
                  final date = seances.keys.elementAt(index);
                  final active = selectedDate == date;

                  return _selectChip(
                    label: date,
                    active: active,
                    onTap: () {
                      setState(() {
                        selectedDate = date;
                        selectedTime = null;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- HEURE ----------------
            if (selectedDate != null) ...[
              const Text(
                "Séances disponibles",
                style:
                TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 45,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: seances[selectedDate]!.length,
                  itemBuilder: (_, index) {
                    final time =
                    seances[selectedDate]![index];
                    final active = selectedTime == time;

                    return _selectChip(
                      label: time,
                      active: active,
                      onTap: () {
                        setState(() => selectedTime = time);
                      },
                    );
                  },
                ),
              ),
            ],

            const Spacer(),

            // ---------------- CONFIRMER ----------------
            GestureDetector(
              onTap: selectedDate != null && selectedTime != null
                  ? () {
                Navigator.pop(context, {
                  "date": selectedDate,
                  "heure": selectedTime,
                });
              }
                  : null,
              child: Opacity(
                opacity: selectedDate != null && selectedTime != null
                    ? 1
                    : 0.4,
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.purpleAccent,
                  ),
                  child: const Center(
                    child: Text(
                      "Confirmer",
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
    );
  }

  // ---------------- SELECT CHIP ----------------

  Widget _selectChip({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.purpleAccent : Colors.white12,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white70,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
