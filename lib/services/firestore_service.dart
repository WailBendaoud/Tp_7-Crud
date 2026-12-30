import 'package:cloud_firestore/cloud_firestore.dart';

/// Service Firestore : toutes les opérations CRUD sur la collection "users".
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  // Raccourci vers la collection "users".
  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');
  // CREATE : crée (ou remplace) le document users/{userId}.
  Future<void> createUser(String userId, Map<String, dynamic> userData) async {
    await _users.doc(userId).set(userData);
  }

  // READ : lit un document, une seule fois.
  Future<DocumentSnapshot<Map<String, dynamic>>> getUser(String userId) async {
    return await _users.doc(userId).get();
  }

  // READ : lit tous les documents, une seule fois.
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
  getAllUsers() async {
    final querySnapshot = await _users.get();
    return querySnapshot.docs;
  }

  // READ en temps réel : un nouvel instantané est émis à chaque changement.
  Stream<QuerySnapshot<Map<String, dynamic>>> usersStream() {
    return _users.orderBy('name').snapshots();
  }

  // READ filtré : noms qui commencent par [prefix] (sensible à la casse).
  // '\uf8ff' est un caractère classé très loin dans l'ordre Unicode.
  Stream<QuerySnapshot<Map<String, dynamic>>> searchUsers(String prefix) {
    return _users
        .where('name', isGreaterThanOrEqualTo: prefix)
        .where('name', isLessThan: '$prefix\uf8ff')
        .orderBy('name')
        .snapshots();
  }

  // UPDATE : modifie uniquement les champs fournis (le document doit exister).
  Future<void> updateUser(String userId, Map<String, dynamic> userData) async {
    await _users.doc(userId).update(userData);
  }

  // DELETE : supprime le document.
  Future<void> deleteUser(String userId) async {
    await _users.doc(userId).delete();
  }

  // Génère un identifiant unique, sans rien écrire dans la base.
  String uid() {
    return _users.doc().id;
  }
}
