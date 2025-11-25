class ChatUser {
  String id;
  String email;
  ChatUser({required this.id, required this.email});

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'email': email});
    return result;
  }

  factory ChatUser.fromMap(Map<String, dynamic> map) {
    return ChatUser(id: map['id'] ?? '', email: map['email'] ?? '');
  }
}
