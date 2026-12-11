import 'package:flutter/material.dart';

// Every Flutter app starts here. runApp displays the widget you pass to it.
void main() {
  runApp(const HelloWorldApp());
}

// StatelessWidget is used because this screen does not need to change its own data.
class HelloWorldApp extends StatelessWidget {
  const HelloWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides common app features such as themes and navigation.
    return MaterialApp(
      title: 'Hello World',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Scaffold provides the standard page layout: app bar and body.
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First Flutter App'),
        ),
        // Center places its child in the middle of the available space.
        body: const Center(
          // Text displays the greeting; TextStyle controls how it looks.
          child: Text(
            'Hello, worlddd!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
