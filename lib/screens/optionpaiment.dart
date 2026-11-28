import 'package:flutter/material.dart';


class PagePaiement extends StatelessWidget {
  final Map<String, dynamic> film;
  final Map<String, dynamic> cinema;
  final Map<String, dynamic> seance;
  final List<String> seats;
  final int total;

  const PagePaiement({
    super.key,
    required this.film,
    required this.cinema,
    required this.seance,
    required this.seats,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stepper
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                  const Spacer(),

                  _stepCircle(1, true),
                  _stepCircle(2, true),
                  _stepCircle(3, true),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Sélectionnez une option de paiement",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),

              const SizedBox(height: 25),

              // CARTE EDAHABIA
              _paymentCard(
                title: "Payer par carte Edahabia",
                image: "assets/images/edahabia.jpg",
                onTap: () {},
              ),

              const SizedBox(height: 20),

              // CARTE CIB
              _paymentCard(
                title: "Payer par carte CIB",
                image: "assets/images/cib.jpg",
                onTap: () {},
              ),

              const Spacer(),

              Center(
                child: Column(
                  children: [
                    const Text(
                      "Montant total",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    Text(
                      "$total DZD",
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Payer maintenant",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepCircle(int number, bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.purpleAccent : Colors.white24,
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

  Widget _paymentCard({
    required String title,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            colors: [Colors.deepPurple, Colors.amber],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Image.asset(image, width: 50),
            ),
          ],
        ),
      ),
    );
  }
}
