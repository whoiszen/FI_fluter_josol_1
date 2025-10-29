import 'package:flutter/material.dart';
import 'custcard.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Widget with IconButton')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          CustomCard(
            title: 'Flutter Card',
            description: 'Tap the icon to see something cool!',
            onTap: () {
              debugPrint('Card tapped!');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Flutter Card tapped!')),
              );
            },
          ),
          CustomCard(
            title: 'Another Card',
            description: 'Tap the icon too!',
            onTap: () {
              debugPrint('Second card tapped!');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Another Card tapped!')),
              );
            },
          ),
        ],
      ),
    );
  }
}

