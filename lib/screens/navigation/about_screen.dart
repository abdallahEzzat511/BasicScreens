import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About'), centerTitle: true),
      body: Center(
        child: Text('This is the About Page', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
