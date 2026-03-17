import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';

class FireAuthScreen extends StatelessWidget {
  const FireAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignInScreen(
      providers: [
        EmailAuthProvider(),
        GoogleProvider(
          clientId:
              "339622392299-7jo4f9vurirbhpspkv9udaubourl733b.apps.googleusercontent.com ",
        ),
      ],
    );
  }
}
