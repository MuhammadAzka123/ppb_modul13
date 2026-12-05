import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference<Map<String, dynamic>> users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot<Map<String, dynamic>>> StreamUsers() {
    return users.snapshots();
  }

  Future<void> createdUsers(String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
