import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SiegePage extends StatefulWidget {
  final Map<String, dynamic> film;
  final Map<String, dynamic> cinema;
  final Map<String, dynamic> seance;

  const SiegePage({
    super.key,
    required this.film,
    required this.cinema,
    required this.seance,
  });

  @override
  State<SiegePage> createState() => _SiegePageState();
}

class _SiegePageState extends State<SiegePage> {
  List<List<Map<String, dynamic>>> seats = [];
  List<Map<String, dynamic>> selectedSeats = [];

  int adultCount = 2;
  int childCount = 0;
  int seatPrice = 800;

  @override
  void initState() {
    super.initState();
    generateCinemaSeats();
  }

  // ======================
  // GÉNÉRATION DES SIÈGES
  // ======================
  void generateCinemaSeats() {
    List<String> rows = [
      "A","B","C","D","E","F","G","H","I","J","K","L","M","N"
    ];

    for (String row in rows) {
      List<Map<String, dynamic>> rowSeats = [];

      for (int i = 1; i <= 11; i++) {
        rowSeats.add({
          "row": row,
          "number": i,
          "name": "$row$i",
          "status": "available",
        });
      }

      seats.add(rowSeats);
    }
  }

  // ======================
  // FORMAT SÉANCE
  // ======================
  String get formattedSeance {
    DateTime date = DateTime.parse(widget.seance["startTime"]);
    return DateFormat('dd/MM/yyyy – HH:mm').format(date);
  }

  int get totalPrice {
    return (adultCount + childCount) * seatPrice;
  }

  bool canSelectMore() {
    return selectedSeats.length < (adultCount + childCount);
  }

  void toggleSeat(Map<String, dynamic> seat) {
    if (seat["status"] == "unavailable") return;

    setState(() {
      if (seat["status"] == "selected") {
        seat["status"] = "available";
        selectedSeats.remove(seat);
      } else {
        if (!canSelectMore()) return;
        seat["status"] = "selected";
        selectedSeats.add(seat);
      }
    });
  }

  void adjustSelectedSeats() {
    int max = adultCount + childCount;
    while (selectedSeats.length > max) {
      final seat = selectedSeats.removeLast();
      seat["status"] = "available";
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [

            // ================= HEADER =================
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    widget.film["titre"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),

            const SizedBox(height: 10),
            const Text("Écran", style: TextStyle(color: Colors.white)),

            // ================= SALLE =================
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 11,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 12,
                ),
                itemCount: seats.length * 11,
                itemBuilder: (_, index) {
                  int row = index ~/ 11;
                  int col = index % 11;
                  final seat = seats[row][col];

                  return GestureDetector(
                    onTap: () => toggleSeat(seat),
                    child: Container(
                      decoration: BoxDecoration(
                        color: seat["status"] == "unavailable"
                            ? Colors.grey
                            : seat["status"] == "selected"
                            ? Colors.purple
                            : Colors.green,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  );
                },
              ),
            ),

            // ================= RÉCAP =================
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1B2F),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Récapitulatif",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text("🏢 Cinéma : ${widget.cinema["name"]}",
                      style: const TextStyle(color: Colors.white70)),
                  Text("🎬 Film : ${widget.film["titre"]}",
                      style: const TextStyle(color: Colors.white70)),
                  Text("⏰ Séance : $formattedSeance",
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text(
                    selectedSeats.isEmpty
                        ? "💺 Aucun siège sélectionné"
                        : "💺 Sièges : ${selectedSeats.map((e) => e["name"]).join(", ")}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const Divider(color: Colors.white24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Montant total",
                          style: TextStyle(color: Colors.white)),
                      Text(
                        "$totalPrice DZD",
                        style: const TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ================= PAIEMENT =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: selectedSeats.length ==
                    (adultCount + childCount)
                    ? () => Navigator.pop(context)
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Continuer vers le paiement"),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
