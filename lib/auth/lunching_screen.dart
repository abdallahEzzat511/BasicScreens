import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/fire_auth_screen.dart';
import 'package:flutter_application_1/screens/tracker.dart';
// import 'package:flutter_application_1/auth/auth_screen.dart';

class LunchingScreen extends StatelessWidget {
  const LunchingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return Tracker();
        } else {
          return FireAuthScreen();
        }
      },
    );
  }
}
