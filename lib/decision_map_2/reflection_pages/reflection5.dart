// lib/decision_map_2/reflection_pages/reflection5.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Accepts `day` and `mapping` so we can branch on Day 3 Map 1/3.
// 2) ✨ NEW: Conditional prompt override for Day 3 — replace the prompt text when (day == 3 && (mapping == 1 || mapping == 3)).
// 3) ✨ NEW: Threads `day` & `mapping` forward to Reflection6Page.
// 4) 🧭 Everything else (slider behavior, storage) remains the same.

import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection6.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection5Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✨ NEW: thread day & mapping for Day 3 branching downstream
  final int day;       // ← NEW
  final int mapping;   // ← NEW

  const Reflection5Page({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← NEW
    required this.mapping,   // ← NEW
  });

  @override
  State<Reflection5Page> createState() => _Reflection5PageState();
}

class _Reflection5PageState extends State<Reflection5Page> {        // ← fixed name
  double _sliderValue = 3.0;
  final Map<double, String> _sliderLabels = {
    1.0: 'Cluttered',
    2.0: 'Mostly Cluttered',
    3.0: 'Neutral',
    4.0: 'Mostly Clear',
    5.0: 'Clear',
  };

  // ✨ NEW: convenience getter — difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2)
  bool get _isDay3Alt => (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  Widget build(BuildContext context) {
    // ✨ NEW: Conditionally override the prompt for Day 3 (placeholder text shown — replace with your exact copy)
    final String promptText = _isDay3Alt
        ? 'Is your mind cluttered or clear?'
        : 'Is your mind cluttered or clear?';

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

              // Progress text stays 1 of 7 for Reflection 5 in Map 2
              const Center(
                child: Text(
                  '1 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ✨ NEW: prompt now conditionally changes for Day 3
              Text(
                promptText,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 30),

              // Slider container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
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
                        Text('Cluttered', style: TextStyle(fontSize: 14, color: Colors.black54)),
                        Text('Clear', style: TextStyle(fontSize: 14, color: Colors.black54)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Save the selected label (you can also store the numeric value if desired)
                    DecisionSession.instance.reflections['reflection5'] =
                        _sliderLabels[_sliderValue] ?? '';

                    // ✨ NEW: thread day/mapping forward so later reflections can branch on Day 3 as well
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection6Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,         // ← NEW
                          mapping: widget.mapping, // ← NEW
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
