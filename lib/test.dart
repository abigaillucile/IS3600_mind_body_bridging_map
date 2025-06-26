import 'package:flutter/material.dart';

void main() {
  runApp(const TestApp());
}

// no data - a class stateless wiget is just pixles on the screen 
class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: const Text('Here we go!'),
        ),
        body: Center(
          child: Container(
            child: Center(child: const Text('Hi')),
            margin: const EdgeInsets.all(100),
            padding: const EdgeInsets.all(10),
            color: Colors.grey,
            height: 100,
            width: 100,
          ),
        )
      )
    );
  }
}
