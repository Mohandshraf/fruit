import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:commerc/core/services/database_service.dart';
import 'package:firebase_core/firebase_core.dart';

class FirestoreService implements DatabaseService {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  @override
  Future<void> addData(
      {required String path, required Map<String, dynamic> data}) async {
    await firestore.collection(path).add(data);
  }
}
