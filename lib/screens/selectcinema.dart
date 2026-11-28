import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CinemaSelection extends StatelessWidget {
  final Map<String, dynamic> film;

  const CinemaSelection({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Choisissez un cinéma",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("films")
            .doc("Progamme")
            .collection("liste")
            .doc(film["docId"])
            .collection("cinemas")
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.purpleAccent),
            );
          }

          var cinemas = snapshot.data!.docs;

          if (cinemas.isEmpty) {
            return const Center(
              child: Text(
                "Aucun cinéma disponible",
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cinemas.length,
            itemBuilder: (context, index) {
              var doc = cinemas[index];
              var data = doc.data();

              return GestureDetector(
                onTap: () {
                  Navigator.pop(context, {
                    "docId": doc.id,
                    "nom": data["nom"],
                    "adresse": data["adresse"],
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.purpleAccent),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.purpleAccent),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          data["nom"] ?? "Sans nom",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
