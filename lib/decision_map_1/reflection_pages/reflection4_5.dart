// lib/decision_map_1/reflection_pages/reflection4_5.dart
//
// ✅ NEW FILE: Day-3-only extra reflection between Reflection4 and Map 2
// Purpose: Ask one extra question (4.5) ONLY when Day == 3 and Mapping == (1 or 3).
// Storage: Saves into DecisionSession.instance.reflections['reflection4_5']
// Next:   After saving, proceeds to Decision Map 2 intro page (DecisionMap2Page).

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/decision_map2.dart'; // ✅ Next step after 4.5

class Reflection4_5Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✅ Keep threading day/mapping so downstream pages and gating keep working
  final int day;
  final int mapping;

  const Reflection4_5Page({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← threaded for consistency
    required this.mapping,   // ← threaded for consistency
  });

  @override
  State<Reflection4_5Page> createState() => _Reflection4_5PageState();
}

class _Reflection4_5PageState extends State<Reflection4_5Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🔎 UI mirrors your other reflection pages for a seamless look/feel
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection (Day 3 Extra)'),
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

              // 🔢 Numbering: call this “4.5” to clearly indicate the inserted item on Day 3
              const Center(
                child: Text(
                  '4.5 (Day 3 only)',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 📝 PLACEHOLDER PROMPT — replace with your actual Day-3 extra question text
              const Text(
                'DAY 3 EXTRA QUESTION — placeholder text. '
                'Replace this with your specific Day 3, Map 1/3 extra reflection prompt.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 30),

              // 🧾 Response input area
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _responseController,
                  textAlign: TextAlign.start,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    hintText: 'Write your response here...',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ▶️ Continue to Map 2 (intro) after saving this extra answer
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // ✅ SAVE EXTRA ANSWER under a stable key (picked earlier for Day-3 only)
                    DecisionSession.instance.reflections['reflection4_5'] =
                        _responseController.text.trim();

                    // ✅ PROCEED TO DECISION MAP 2 INTRO PAGE (unchanged downstream flow)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DecisionMap2Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,         // ← keep threading
                          mapping: widget.mapping, // ← keep threading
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
