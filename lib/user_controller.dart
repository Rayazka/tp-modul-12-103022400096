import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  // Referensi ke collection 'users' di Firestore
  final CollectionReference usersCollection =
      FirebaseFirestore.instance.collection('users');

  // Mengambil semua data users secara real-time (Stream)
  Stream<QuerySnapshot> streamUsers() {
    return usersCollection.snapshots();
  }

  // Menambahkan data users ke dalam database
  Future<void> createUsers(String name, String description) async {
    await usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(), // Opsional: untuk pengurutan
    });
  }
}