import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/services/auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeServices {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static Stream<List<ChatUser>> getUsers() {
    final queryStream =
        _db
            .collection("users")
            .where("id", isNotEqualTo: AuthService.getCurrentUserId())
            .snapshots();
    return queryStream.map((snapshot) {
      return snapshot.docs.map((doc) => ChatUser.fromMap(doc.data())).toList();
    });
  }
}
