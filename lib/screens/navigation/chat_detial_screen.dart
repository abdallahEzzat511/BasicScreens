import 'package:flutter/material.dart';

class ChatDetailsPage extends StatelessWidget {
  final String chatName;

  const ChatDetailsPage({super.key, required this.chatName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(chatName)),
      body: Center(
        child: Text('Chat with $chatName', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
