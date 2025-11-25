import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome, ${user.name}!")),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text("Hello, ${user.name}!", style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          Text("Email: ${user.email}"),
          Text("Phone: ${user.phone}"),
          const SizedBox(height: 20),
          ElevatedButton(
            child: const Text("Logout"),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          )
        ]),
      ),
    );
  }
}
