import 'package:attempt1/models/decision_session.dart';
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/thought_page_2.dart';

// You might navigate back to homepage or a new flow from here
// import 'package:attempt1/homepage.dart';

class DecisionMap2Page extends StatefulWidget {
  final DateTime initialTimestamp;
  final String? decisionText; // New parameter to receive the decision text

  const DecisionMap2Page({
    super.key,
    required this.initialTimestamp,
    this.decisionText, // Now it can receive the decision text
  });

  @override
  State<DecisionMap2Page> createState() => _DecisionMap2PageState();
}

class _DecisionMap2PageState extends State<DecisionMap2Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Map 2'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Instruction Text
              const Text(
                "Before you continue, open yourself to your senses. Listen to background sounds, experience your body's pressure on your seat, feel your feet on the floor, and notice your fingers as you hold your phone. If you have thoughts, gently return to listening to background sounds and tuning in to your senses. Once you feel settled, transition to the next page and start writing whatever comes to mind about the decision in the thought boxes. Watch the words appear on the screen, keep feeling the phone in your hand, and listen to any background sounds. Write for a couple of minutes.",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 50),
              // "Next Step" Button in the body, centered
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to thought_page_2.dart, passing the original decision and timestamp
                    // For now, using a placeholder or assuming it's available.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThoughtPage2(
                          decisionText: DecisionSession.instance.decisionText,
                          initialTimestamp: widget.initialTimestamp,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Next Step',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
