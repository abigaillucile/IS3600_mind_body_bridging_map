// lib/view/pages/thought_page.dart
import 'package:flutter/material.dart';

class ThoughtPage extends StatelessWidget {
  // This page will eventually display the user's decision.
  // For now, it's a simple placeholder.
  final String? decisionText; // Optional parameter to receive the decision

  const ThoughtPage({super.key, this.decisionText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thought'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white, // For back button and title text color
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'This is the Thought Page!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              if (decisionText != null && decisionText!.isNotEmpty)
                Column(
                  children: [
                    const Text(
                      'Your Decision Was:',
                      style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      decisionText!,
                      style: const TextStyle(fontSize: 20, color: Colors.blueAccent),
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              else
                const Text(
                  'No decision input received yet.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
