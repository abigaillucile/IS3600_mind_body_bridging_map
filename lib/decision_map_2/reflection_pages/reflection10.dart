// lib/decision_map_2/reflection_pages/reflection10.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Accepts `day` and `mapping` (you already had this; keeping it).
// 2) ✨ NEW: Day-3 override logic — if (day == 3 && (mapping == 1 || mapping == 3))
//    we swap the prompt text with a placeholder for your day-3 copy.
// 3) 🔗 Ensures `day`/`mapping` are passed forward to Reflection11Page.
// 4) 🧭 All other behavior remains the same.

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection11.dart';

class Reflection10Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✨ Keep threading day/mapping through
  final int day;        // ← ensures correct Day 3 logic
  final int mapping;    // ← ensures Map 1/3 branching on Day 3

  const Reflection10Page({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← keep
    required this.mapping,   // ← keep
  });

  @override
  State<Reflection10Page> createState() => _Reflection10PageState();
}

class _Reflection10PageState extends State<Reflection10Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  // ✨ NEW: Convenience flag for difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2)
  bool get _isDay3Alt => (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  Widget build(BuildContext context) {
    // ✨ NEW: Conditional prompt (replace placeholder with your Day 3 copy)
    final String prompt = _isDay3Alt
        ? 'Describe how that dominant thinking mode influences your behavior:'
        : 'Describe how being familiar with your two thinking modes positively impacts your decision-making:';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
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

              const Center(
                child: Text(
                  '6 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ✨ NEW: Uses the conditional prompt
              Text(
                prompt,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 30),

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

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Store answer (key unchanged)
                    DecisionSession.instance.reflections['reflection10'] =
                        _responseController.text.trim();

                    // 🔗 Thread day/mapping forward
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection11Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,         // ← keep threading
                          mapping: widget.mapping, // ← keep threading
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Next Question', style: TextStyle(color: Colors.white, fontSize: 16)),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
