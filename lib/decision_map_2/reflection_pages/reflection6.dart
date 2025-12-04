// lib/decision_map_2/reflection_pages/reflection6.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Accepts `day` and `mapping` so we can keep context flowing.
// 2) 🔗 Threads `day`/`mapping` forward to Reflection7Page.
// 3) 🧹 Prompt remains the same — Reflection 6 is NOT one of the day-3 overrides.

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection7.dart';

class Reflection6Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✨ NEW: thread through day/mapping (no conditional copy needed here)
  final int day;        // ← NEW
  final int mapping;    // ← NEW

  const Reflection6Page({
    super.key,
    required this.initialTimestamp,
    required this.day,        // ← NEW
    required this.mapping,    // ← NEW
  });

  @override
  State<Reflection6Page> createState() => _Reflection6PageState();
}

class _Reflection6PageState extends State<Reflection6Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No day-3 branching here by design (Reflection 6 stays universal)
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
                  '3 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Describe any difference in mind clutter between Map 1 and Map 2:',
                style: TextStyle(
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
                    // Store answer as before
                    DecisionSession.instance.reflections['reflection6'] =
                        _responseController.text.trim();

                    // 🔗 Thread day/mapping forward
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection7Page(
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

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
