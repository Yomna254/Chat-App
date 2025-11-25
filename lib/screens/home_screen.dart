import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/screens/chat_screen.dart';
import 'package:chat_app/services/home_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final User user;
  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    handleNotifications();
  }

  String title = '';
  String body = '';

  Future<void> handleNotifications() async {
    final remoteMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (remoteMessage != null) {
      handleMessage(remoteMessage);
    }
    FirebaseMessaging.onMessageOpenedApp.listen((remoteMessage) {
      handleMessage(remoteMessage);
    });

    FirebaseMessaging.onMessage.listen((remoteMessage) {
      handleMessage(remoteMessage);
    });
  }

  void handleMessage(RemoteMessage message) {
    final notification = message.notification;
    ChatUser userNotification = ChatUser(
      email: notification?.title ?? '',
      id: notification?.body ?? '',
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(user: userNotification),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Messages",
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.logout, color: Colors.black),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: HomeServices.getUsers(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final users = snapshot.data!;

          if (users.isEmpty) {
            return const Center(child: Text("No users found"));
          }
          return ListView.separated(
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(user: users[index]),
                    ),
                  );
                },
                child: ListTile(
                  title: Text(
                    users[index].email.split('@').first,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text('Hey there! I am using messages'),
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 217, 247, 217),
                    child: Icon(
                      Icons.person,
                      color: const Color.fromARGB(255, 38, 87, 39),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder:
                (context, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Divider(),
                ),
            itemCount: snapshot.data!.length,
          );
        },
      ),
    );
  }
}
