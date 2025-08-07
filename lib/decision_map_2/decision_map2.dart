import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/decision_map_2/thought_page_2.dart'; // Import the new thought page

// You might navigate back to homepage or a new flow from here
// import 'package:attempt1/homepage.dart';

class DecisionMap2Page extends StatefulWidget {
  final DateTime initialTimestamp;
  // It's assumed decisionText is passed from previous pages,
  // but DecisionMap2Page itself doesn't explicitly receive it in its constructor.
  // It will need to be retrieved from a shared state or database in a real app.
  // For now, we'll assume it's accessible or passed implicitly for the next step.

  const DecisionMap2Page({super.key, required this.initialTimestamp});

  @override
  State<DecisionMap2Page> createState() => _DecisionMap2PageState();
}

class _DecisionMap2PageState extends State<DecisionMap2Page> {
  // For demonstration, we'll assume the decisionText can be accessed or re-passed.
  // In a real app, you'd likely fetch it from a database or a shared state management solution.
  final String _decisionText = "Your previous decision goes here (from DB/state)"; // Placeholder

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MM/dd/yyyy').format(widget.initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(widget.initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.0,
        backgroundColor: const Color(0xFF4682B4),
        centerTitle: true,
        title: const Padding(
          padding: EdgeInsets.only(top: 30.0),
          child: Text(
            'Decision Map 2 Instruction',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontFamily: 'Karla',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, size: 45, color: Colors.white),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))],)
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timestamp
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       formattedDate,
              //       style: const TextStyle(
              //         fontSize: 16,
              //         fontFamily: 'Karla',
              //         fontWeight: FontWeight.w400,
              //       ),
              //     ),
              //     Text(
              //       formattedTime,
              //       style: const TextStyle(
              //         fontSize: 16,
              //         fontFamily: 'Karla',
              //         fontWeight: FontWeight.w400,
              //       ),
              //     ),
              //   ],
              // ),
              const SizedBox(height: 20),
              // Instruction Text
              const Text(
                'Before you continue, open yourself to your senses. Listen to background sounds, experience your body\'s pressure on your seat, feel your feet on the floor, and notice your fingers as you type. As you do this, gently begin to listening to background sounds and tuning in to your senses. Once you feel settled, transition to the next page and start writing whatever comes to mind about the decision around the oval. Watch the ink go onto the paper, feel the pen in your hand, and listen to any background sounds. Write for a couple of minutes.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 50),
              // "Next Step" Button in the body, centered
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to thought_page_2.dart, passing the original decision and timestamp
                    // TODO: Future Database Integration - Retrieve actual decisionText from DB/state
                    // For now, using a placeholder or assuming it's available.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThoughtPage2(
                          decisionText: _decisionText, // This needs to be the actual decision from Map 1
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
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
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