import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/screens/home_screen.dart';
import 'package:chat_app/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:flutter/material.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return HomeScreen(user: FirebaseAuth.instance.currentUser!);
          } else {
            return SignInScreen(
              providers: [EmailAuthProvider()],
              actions: [
                AuthStateChangeAction<UserCreated>((context, state) async {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    final chatUser = ChatUser(
                      id: user.uid,
                      email: user.email ?? "",
                    );

                    await AuthService.saveUserToFirestore(chatUser);
                  }
                }),
              ],
              headerBuilder: (context, constraints, shrinkOffset) {
                return Column(
                  children: [
                    Icon(Icons.chat, color: Colors.green),
                    Text("Welcome to Flutter Chat"),
                  ],
                );
              },
            );
          }
        },
      ),
    );
  }
}
