import 'package:chat_app/models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> sendMessage(Message message) async {
    final messageDoc = _db.collection("messages").doc();
    message.id = messageDoc.id;
    await messageDoc.set(message.toMap());
  }

  static Stream<List<Message>> getMessages({
    required String senderId,
    required String receiverId,
  }) {
    final queryStream =
        _db
            .collection("messages")
            .where("senderId", whereIn: [senderId, receiverId])
            .where("receiverId", whereIn: [senderId, receiverId])
            .orderBy("timestamp", descending: true)
            .snapshots();

    return queryStream.map((snapshot) {
      return snapshot.docs.map((doc) => Message.fromMap(doc.data())).toList();
    });
  }
}
