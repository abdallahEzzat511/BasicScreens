import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/navigation/about_screen.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calls'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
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
        children: const [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Mom'),
            subtitle: Text('Missed Call'),
            trailing: Icon(Icons.call, color: Colors.teal),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Dad'),
            subtitle: Text('Missed Call'),
            trailing: Icon(Icons.call, color: Colors.teal),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Best Friend'),
            subtitle: Text('Missed Call'),
            trailing: Icon(Icons.call, color: Colors.teal),
          ),
        ],
      ),
    );
  }
}
