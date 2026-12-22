import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../components/loading_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/welcome_screen.dart';

class AuthWrapper extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingScreen();
        } else if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;
          if (user == null) {
            return WelcomeScreen();
          } else {
            return ChatScreen();
          }
        }

        return WelcomeScreen();
      },
    );
  }
}
