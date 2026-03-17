import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/navigation/about_screen.dart';
import 'package:flutter_application_1/screens/navigation/chat_detial_screen.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chats'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Flutter Devs Group'),
            subtitle: Text('Last message preview...'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ChatDetailsPage(chatName: 'Flutter Devs Group'),
                ),
              );
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Project Team'),
            subtitle: Text('Last message preview...'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatDetailsPage(chatName: 'Project Team'),
                ),
              );
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('John Doe'),
            subtitle: Text('Last message preview...'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatDetailsPage(chatName: 'John Doe'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
