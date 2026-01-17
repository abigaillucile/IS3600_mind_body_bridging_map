// lib/decision_map_1/reflection_pages/reflection2.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/reflection_pages/reflection3.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection2Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✅ carry day/mapping so later pages can branch for Day 3
  final int day; // which day this mapping belongs to
  final int mapping; // which mapping (1..3)

  const Reflection2Page({
    super.key,
    required this.initialTimestamp,
    required this.day,
    required this.mapping,
  });

  @override
  State<Reflection2Page> createState() => _Reflection2PageState();
}

class _Reflection2PageState extends State<Reflection2Page> {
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
    // 🔁 ONLY CHANGE: compute total questions dynamically
    final bool isDay3Special = (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);
    final int totalQuestions = isDay3Special ? 5 : 4;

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
          // (UI only — unchanged)
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // 🔁 ONLY CHANGE APPLIED HERE: use conditional total in the label
              Center(
                child: Text(
                  '2 of $totalQuestions',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 PROMPT: same across days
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

              // (UI container)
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
                        setState(() => _sliderValue = newValue);
                      },
                      activeColor: const Color(0xFF4682B4),
                      inactiveColor: Colors.grey.shade50,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tense',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                        Text(
                          'Relaxed',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // ✅ SAVE: same behavior for all days
                    DecisionSession.instance.reflections['reflection2'] =
                        _sliderLabels[_sliderValue] ?? '';

                    // ✅ NAV: pass day/mapping forward (needed for Day-3 branching later)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection3Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day, // ← keep threading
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Next Question',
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
