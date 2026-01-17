// lib/decision_map_2/reflection_pages/reflection9.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Accepts `day` and `mapping` so we keep flow context.
// 2) ✨ NEW: Day-3 override logic — if (day == 3 && (mapping == 1 || mapping == 3))
//    we swap the prompt text with a placeholder for your day-3 copy.
// 3) 🔗 Passes `day`/`mapping` forward to Reflection10Page.
// 4) 🧭 Everything else remains identical to your baseline flow.

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection10.dart';

class Reflection9Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✨ NEW: thread through day/mapping (keeps navigation context intact)
  final int day;        // ← NEW
  final int mapping;    // ← NEW

  const Reflection9Page({
    super.key,
    required this.initialTimestamp,
    required this.day,        // ← NEW
    required this.mapping,    // ← NEW
  });

  @override
  State<Reflection9Page> createState() => _Reflection9PageState();
}

class _Reflection9PageState extends State<Reflection9Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  bool get _isDay3Alt => (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2); // ✨ NEW: difficulty maps
  bool get _isDay1Map1 => widget.day == 1 && widget.mapping == 1; // ✨ NEW: Day 1 Map 1 condition

  @override
  Widget build(BuildContext context) {
    // ✨ NEW: Conditional prompt with three cases:
    // 1) Day 3 Maps 1 & 3: Day 3 specific prompt
    // 2) Day 1 Map 1: "Describe the changes..." prompt
    // 3) All other cases: "Describe how you recognize..." prompt
    final String prompt = _isDay3Alt
        ? 'Describe which of your thinking modes is dominant on your maps:'
        : _isDay1Map1
            ? 'Describe the changes in your thinking, feeling, and actions between map 1 and map 2:'
            : 'Describe how you recognize each of your thinking modes on your maps and in daily life:';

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
                  '5 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ✨ NEW: Uses conditional prompt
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
                    // store answer (key unchanged)
                    DecisionSession.instance.reflections['reflection9'] =
                        _responseController.text.trim();

                    // 🔗 Thread day/mapping forward
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection10Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,         // ← NEW (threaded)
                          mapping: widget.mapping, // ← NEW (threaded)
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
