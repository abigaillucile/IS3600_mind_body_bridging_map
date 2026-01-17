// lib/decision_map_2/decision_map2.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented below):
// 1) Accepts `day` and `mapping` so we can branch copy for Day 3 Maps 1 & 3.
// 2) Shows different pre-writing guidance text IFF (day == 3 && (mapping == 1 || mapping == 3)).
// 3) Threads `day`, `mapping`, and `initialTimestamp` forward to ThoughtPage2.
// 4) Keeps UI/behavior identical otherwise (minimal change).

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/thought_page_2.dart';

class DecisionMap2Page extends StatefulWidget {
  final DateTime initialTimestamp;
  final String? decisionText;

  // ✅ NEW: threading day/mapping so we can branch copy for Day 3 Maps 1 & 3
  final int day;        // ← NEW
  final int mapping;    // ← NEW

  const DecisionMap2Page({
    super.key,
    required this.initialTimestamp,
    this.decisionText,
    required this.day,       // ← NEW
    required this.mapping,   // ← NEW
  });

  @override
  State<DecisionMap2Page> createState() => _DecisionMap2PageState();
}

class _DecisionMap2PageState extends State<DecisionMap2Page> {
  // ✅ Helper: choose text based on (day,mapping)
  String get _instructionText {
    // ✅ Difficulty maps copy (Day 3 Maps 1 & 3, or Day 5 Map 2)
    if ((widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2)) {
      return
        // 🔁 PLACEHOLDER — replace with your Day-3 specific pre-writing guidance
        'Before you continue, open yourself to your senses. Listen to background sounds, '
        'experience your body\'s pressure on your seat, feel your feet on the floor, and '
        'notice your fingers as you hold your phone. If you have thoughts, gently return to '
        'listening to background sounds and tuning in to your senses. Once you feel settled, '
        'transition to the next page and start writing whatever comes to mind about the difficulty '
        'in the thought boxes. Watch the words appear on the screen, keep feeling the phone in '
        'your hand, and listen to any background sounds. Write for a couple of minutes.';
    }

    // 🔁 Default copy (all other days/maps)
    return
        'Before you continue, open yourself to your senses. Listen to background sounds, '
        'experience your body\'s pressure on your seat, feel your feet on the floor, and '
        'notice your fingers as you hold your phone. If you have thoughts, gently return to '
        'listening to background sounds and tuning in to your senses. Once you feel settled, '
        'transition to the next page and start writing whatever comes to mind about the decision '
        'in the thought boxes. Watch the words appear on the screen, keep feeling the phone in '
        'your hand, and listen to any background sounds. Write for a couple of minutes.';
  }

  @override
  Widget build(BuildContext context) {
    final decisionToPass = widget.decisionText ?? DecisionSession.instance.decisionText;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Map 2'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: const Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // ✅ This block now uses the branchable text above
              Text(
                _instructionText,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 50),

              // ▶️ Keep the button placement and style consistent with your current app
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // ✅ Thread day/mapping/initialTimestamp forward unchanged
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThoughtPage2(
                          decisionText: decisionToPass,
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,           // ← NEW (threaded)
                          mapping: widget.mapping,   // ← NEW (threaded)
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
