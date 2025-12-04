// lib/decision_map_2/reflection_pages/reflection7.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Accepts `day` and `mapping` so we can keep context flowing.
// 2) 🔗 Passes `day`/`mapping` forward to Reflection8Page.
// 3) 🧭 No day-3 specific copy here — Reflection 7 is NOT overridden by day-3 rules.
//    (It remains the same slider question: "Is your body tense or relaxed?")

import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection8.dart';

class Reflection7Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✨ NEW: thread through day/mapping (keeps navigation context intact)
  final int day;        // ← NEW
  final int mapping;    // ← NEW

  const Reflection7Page({
    super.key,
    required this.initialTimestamp,
    required this.day,        // ← NEW
    required this.mapping,    // ← NEW
  });

  @override
  State<Reflection7Page> createState() => _Reflection7PageState();
}

class _Reflection7PageState extends State<Reflection7Page> {
  double _sliderValue = 3.0;
  final Map<double, String> _sliderLabels = {
    1.0: 'Tense',
    2.0: 'Mostly Tense',
    3.0: 'Neutral',
    4.0: 'Mostly Relaxed',
    5.0: 'Relaxed',
  };



  @override
  Widget build(BuildContext context) {
    // No day-3 branching here by design (Reflection 7 stays universal)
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
                  '2 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Is your body tense or relaxed?',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 30),

              // slider container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      _sliderLabels[_sliderValue]!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontFamily: 'Karla',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Slider(
                      value: _sliderValue,
                      min: 1.0,
                      max: 5.0,
                      divisions: 4,
                      onChanged: (double newValue) {
                        setState(() {
                          _sliderValue = newValue;
                        });
                      },
                      activeColor: const Color(0xFF4682B4),
                      inactiveColor: Colors.grey.shade50,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Tense', style: TextStyle(fontSize: 14, color: Colors.black54)),
                        Text('Relaxed', style: TextStyle(fontSize: 14, color: Colors.black54)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // store label in the session (unchanged)
                    DecisionSession.instance.reflections['reflection7'] =
                        _sliderLabels[_sliderValue] ?? '';

                    // 🔗 Thread day/mapping forward
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection8Page(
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
