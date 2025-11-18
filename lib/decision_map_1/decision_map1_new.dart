// lib/decision_map_1/decision_map1.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/decision_page.dart';

class DecisionMap1Page extends StatefulWidget {
  // CHANGED: Removed `final DateTime initialTimestamp;`
  // Reason: `initialTimestamp` should be created when this page mounts,
  // then passed forward. Keeping it on the State (not the Widget) avoids
  // the "final field not initialized" error.

  final String? decisionText; // (kept) optional, not required here

  // ↓ required inputs for this flow
  final int day;
  final int mapping;

  const DecisionMap1Page({
    super.key,
    this.decisionText,
    required this.day,
    required this.mapping,
  });

  // CHANGED: Removed the (invalid) initState() from the StatefulWidget.
  // Reason: lifecycle methods like initState belong to the State subclass.
  @override
  State<DecisionMap1Page> createState() => _DecisionMap1PageState();
}

class _DecisionMap1PageState extends State<DecisionMap1Page> {
  // CHANGED: Create timestamp here in State (instead of on the Widget).
  late final DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = DateTime.now(); // CHANGED: initialize correctly
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // CHANGED: Title now matches this page (was "Decision Map 2").
        title: const Text('Decision Map 1'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: const Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Text("Hello")),


      // body: SingleChildScrollView(
      //   child: Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: const [
      //         SizedBox(height: 20),
      //         Text(
      //           "Before you continue, open yourself to your senses. Listen to background sounds, experience your body's pressure on your seat, feel your feet on the floor, and notice your fingers as you hold your phone. If you have thoughts, gently return to listening to background sounds and tuning in to your senses. Once you feel settled, transition to the next page and start writing whatever comes to mind about the decision in the thought boxes. Watch the words appear on the screen, keep feeling the phone in your hand, and listen to any background sounds. Write for a couple of minutes.",
      //           style: TextStyle(
      //             color: Colors.black,
      //             fontSize: 18,
      //             fontFamily: 'Karla',
      //             fontWeight: FontWeight.w400,
      //           ),
      //         ),
      //         SizedBox(height: 50),
      //       ],
      //     ),
      //   ),
      // ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Center(
            child: ElevatedButton(
              onPressed: () {
                // CHANGED: Pass the timestamp from State, not from `widget`.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DecisionPage(
                      initialTimestamp: _initialTimestamp, // CHANGED
                      day: widget.day,
                      mapping: widget.mapping,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Next Step', style: TextStyle(color: Colors.white, fontSize: 16)),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
