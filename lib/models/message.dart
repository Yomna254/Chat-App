class Message {
  String? id;
  String text;
  String senderId;
  String receiverId;
  String timestamp;

  Message({
    this.id,
    required this.text,
    required this.receiverId,
    required this.senderId,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'text': text});
    result.addAll({'senderId': senderId});
    result.addAll({'receiverId': receiverId});
    result.addAll({'timestamp': timestamp});

    return result;
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      receiverId: map['receiverId'],
      senderId: map['senderId'],
      timestamp: map['timestamp'],
    );
  }
}
