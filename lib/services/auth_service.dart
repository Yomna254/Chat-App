import 'package:chat_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static Future<void> saveUserToFirestore(ChatUser user) async {
    final userDoc = _db.collection("users").doc(user.id);
    await userDoc.set(user.toMap());
  }

  static String getCurrentUserId() {
    return FirebaseAuth.instance.currentUser?.uid ?? "";
  }
}
