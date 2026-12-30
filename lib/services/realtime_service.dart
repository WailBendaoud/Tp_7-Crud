import 'package:firebase_database/firebase_database.dart';

/// Service Realtime Database : CRUD sur le noeud "users" de l'arbre JSON.
class RealtimeService {
  // Référence vers le noeud /users.
  final DatabaseReference _users = FirebaseDatabase.instance.ref('users');

  // CREATE : push() génère une clé unique, puis set() écrit les données.
  Future<String> createUser(Map<String, dynamic> userData) async {
    final newRef = _users.push();
    await newRef.set(userData);
    return newRef.key!;
  }

  // READ : lit un noeud, une seule fois.
  Future<DataSnapshot> getUser(String userId) async {
    return await _users.child(userId).get();
  }

  // READ en temps réel : un événement est émis à chaque changement sous /users.
  Stream<DatabaseEvent> usersStream() {
    return _users.onValue;
  }

  // UPDATE : update() modifie seulement les champs fournis.
  // (set() remplacerait tout le noeud et effacerait les autres champs.)
  Future<void> updateUser(String userId, Map<String, dynamic> userData) async {
    await _users.child(userId).update(userData);
  }

  // DELETE : supprime le noeud.
  Future<void> deleteUser(String userId) async {
    await _users.child(userId).remove();
  }
}
