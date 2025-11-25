import 'package:chat_app/models/message.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/services/auth_service.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final ChatUser user;
  const ChatScreen({super.key, required this.user});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final TextEditingController _textController;
  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 243, 230),
      appBar: AppBar(title: Text(widget.user.email.split('@').first)),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: ChatService.getMessages(
                senderId: AuthService.getCurrentUserId(),
                receiverId: widget.user.id,
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
                  reverse: true,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment:
                          snapshot.data![index].senderId ==
                                  AuthService.getCurrentUserId()
                              ? AlignmentDirectional.centerEnd
                              : AlignmentDirectional.centerStart,

                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          // height: 30,
                          decoration: BoxDecoration(
                            color:
                                snapshot.data![index].senderId ==
                                        AuthService.getCurrentUserId()
                                    ? Colors.green
                                    : Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                              bottomLeft:
                                  snapshot.data![index].senderId ==
                                          AuthService.getCurrentUserId()
                                      ? Radius.circular(16)
                                      : Radius.circular(0),
                              bottomRight:
                                  snapshot.data![index].senderId ==
                                          AuthService.getCurrentUserId()
                                      ? Radius.circular(0)
                                      : Radius.circular(16),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              snapshot.data![index].text,
                              style: TextStyle(
                                color:
                                    snapshot.data![index].senderId ==
                                            AuthService.getCurrentUserId()
                                        ? Colors.white
                                        : Colors.black,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0, left: 15),
            child: Container(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      decoration: InputDecoration(
                        hintText: "Type a message",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _onFieldSubmitted,
                    icon: Icon(Icons.send, color: Colors.green),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onFieldSubmitted() async {
    final value = _textController.text.trim();
    if (value.isEmpty) {
      return;
    }
    final message = Message(
      text: value,
      receiverId: widget.user.id,
      senderId: AuthService.getCurrentUserId(),
      timestamp: DateTime.now().toIso8601String(),
    );
    await ChatService.sendMessage(message);
    _textController.clear();
  }
}
