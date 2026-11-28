import 'package:cloud_firestore/cloud_firestore.dart';

class FilmService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ----------- STREAM NORMAL (Home) -----------
  Stream<List<Map<String, dynamic>>> getFilms(String categorie) {
    return _db
        .collection("films")
        .doc("programme")       // ✅ corrige l’orthographe
        .collection("liste")    // 🔥 pour l’instant on utilise seulement liste
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data["docId"] = doc.id; // Ajoute l’ID Firestore
        return data;
      }).toList();
    });
  }

  // ----------- STREAM POUR LA RECHERCHE -----------
  Stream<List<Map<String, dynamic>>> searchFilms(String query) {
    return _db
        .collection("films")
        .doc("programme")       // 🔥 correct
        .collection("liste")
        .snapshots()
        .map((snapshot) {
      // Ajout du docId pour chaque film
      final films = snapshot.docs.map((doc) {
        final data = doc.data();
        data["docId"] = doc.id;
        return data;
      }).toList();

      if (query.isEmpty) return films;

      return films.where((film) {
        final title =
            film["titre"]?.toString().toLowerCase() ?? ""; // 🔥 correct field
        return title.contains(query.toLowerCase());
      }).toList();
    });
  }
}
