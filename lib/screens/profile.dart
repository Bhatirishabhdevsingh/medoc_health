import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Center(
          child: CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        ),
        const SizedBox(height: 10),
        const Center(
            child:
                Text("Admin", style: TextStyle(fontWeight: FontWeight.bold))),
        const SizedBox(height: 20),
        setting("Change Password"),
        setting("Export Reports"),
        setting("System Theme"),
        setting("Logout"),
      ],
    );
  }

  Widget setting(String t) => Card(
        child: ListTile(
          title: Text(t),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
      );
}
