import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.blue,
        title: const Text(
          "Popup Menu",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              print(value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "1", child: Text("Option 1")),
              PopupMenuItem(value: "2", child: Text("Option 2")),
              PopupMenuItem(value: "3", child: Text("Option 3")),
            ],
          ),
        ],
      ),
      body: const Center(child: Text("Home Screen")),
    );
  }
}
