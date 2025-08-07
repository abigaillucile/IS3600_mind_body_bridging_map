import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SummaryPage extends StatelessWidget {
  final DateTime initialTimestamp;

  const SummaryPage({super.key, required this.initialTimestamp}); // Removed 'const'

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MM/dd/yyyy').format(initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workbook Complete'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))],)
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Congratulations!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const Text(
                'You have completed your Active-Decision Making Workbook.',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                'Session started on: $formattedDate at $formattedTime',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // TODO: Future Database Integration - Display a summary of all saved data here
              const Text(
                'All your decisions, thoughts, and reflections are now complete.',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {
                  // Navigate back to the home page or start a new workbook
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                child: const Text(
                  'Start New Workbook',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}