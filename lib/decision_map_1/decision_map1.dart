// lib/decision_map_1/decision_map1_bare.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/decision_page.dart';

class DecisionMap1 extends StatefulWidget {
  final int day;
  final int mapping;

  const DecisionMap1({super.key, required this.day, required this.mapping});

  @override
  _DecisionMap1State createState() => _DecisionMap1State();
}

class _DecisionMap1State extends State<DecisionMap1> {
  // ***** NEW: keep a stable timestamp for this mapping flow *****
  late final DateTime _initialTimestamp;

  // ***** NEW: helper to detect difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2) *****
  bool get _isDay3Special =>
      (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  void initState() {
    super.initState();
    // ***** NEW: initialize the timestamp once when this page is created *****
    _initialTimestamp = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    // ***** NEW: default intro text (used for all days/maps except Day 3 Map 1/3) *****
    const String defaultIntro =
        "Welcome! A reminder before you begin: When you're doing the exercises, the importance of the decision that you choose to work on doesn't matter. In fact, it helps to include a variety of decisions as they arise in your life, from mundane to very significant. The aim of mind-body mapping is not to strive for a perfect outcome, mindfulness, or a quiet mind, but rather to do the exercises and gain awareness of your dominant thinking mode. The transformative power of this training comes from consistently doing mind-body mapping exercises and recognizing the signs of your impaired functioning thinking mode. These scientifically designed exercises, done consistently, will automatically rewire your brain, liberate your innate decision-making abilities, and optimize your performance in daily activities. When you are ready to begin, click \"Continue\".";

    // ***** NEW: Day 3 (Map 1 or 3) special intro text — put your actual copy here *****
    const String day3Intro =
        "Welcome! This mapping will be different than the others. Rather than identifying a decision, you will identify a difficulty you have been facing while completing the training. As before, the importance of the difficulty that you choose to work on doesn't matter. The aim of mind-body mapping is not to strive for a perfect outcome, mindfulness, or a quiet mind, but rather to do the exercises and gain awareness of your dominant thinking mode. The transformative power of this training comes from consistently doing mind-body mapping exercises and recognizing the signs of your impaired functioning thinking mode. These scientifically designed exercises, done consistently, will automatically rewire your brain, liberate your innate decision-making abilities, and optimize your performance in daily activities. When you are ready to begin, click \"Continue\".";

    // ***** NEW: choose which intro to show based on day/mapping *****
    final introText = _isDay3Special ? day3Intro : defaultIntro;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Map 1'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      // (unchanged) simple drawer stub
      drawer: const Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // ***** CHANGED: this Text now uses the conditional introText instead of a hard-coded string *****
              Text(
                introText,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 50),

              // ✅ NEW: Button moved into the body to match Map 2 UI layout
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // ***** CHANGED: pass through day/mapping AND the preserved _initialTimestamp *****
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DecisionPage(
                          day: widget.day, // ← passes current day
                          mapping:
                              widget.mapping, // ← passes current mapping
                          initialTimestamp:
                              _initialTimestamp, // ← stable timestamp for this flow
                        ),
                      ),
                    );
                  },
                  // Match Map 2 button style
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 73, 153, 218),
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
                        'Continue',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward,
                          color: Colors.white, size: 16),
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
