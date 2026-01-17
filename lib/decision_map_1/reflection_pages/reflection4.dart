// lib/decision_map_1/reflection_pages/reflection4.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/decision_map2.dart';                // ✅ unchanged: normal next step
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_1/reflection_pages/reflection4_5.dart'; // ✅ day-3-only extra page

class Reflection4Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✅ KEPT: thread day/mapping so we can branch on Day 3, Map 1 or 3
  final int day;
  final int mapping;

  const Reflection4Page({
    super.key,
    required this.initialTimestamp,
    required this.day,
    required this.mapping,
  });

  @override
  State<Reflection4Page> createState() => _Reflection4PageState();
}

class _Reflection4PageState extends State<Reflection4Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  // ✅ Helper: difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2) get the extra 4.5 page
  bool get _isDay3Special => (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  Widget build(BuildContext context) {
    // ✅ 1) Dynamic total: "4 of 5" for Day 3 Map 1/3, else "4 of 4"
    final int totalQuestions = _isDay3Special ? 5 : 4;

    // ✅ 2) NEW alternate prompt text for Day 3 Map 1/3
    const String defaultPrompt =
        'Describe what the impaired functioning thinking mode does to your thoughts, feelings, and actions:';
    const String day3AlternatePrompt =
        'Describe which thinking mode is dominant and how you know:'; // ← replace with your real copy
    final String promptToShow = _isDay3Special ? day3AlternatePrompt : defaultPrompt;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: const Drawer(child: Column(children: [DrawerHeader(child: Text('Menu'))])),
      body: SingleChildScrollView(
        child: Padding(
          // (UI only — unchanged)
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // ✅ UPDATED: dynamic counter
              Center(
                child: Text(
                  '4 of $totalQuestions',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ✅ NEW: conditional prompt text
              Text(
                promptToShow,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 30),

              // (UI container)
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
                    // ✅ SAVE
                    DecisionSession.instance.reflections['reflection4'] =
                        _responseController.text.trim();

                    // ✅ CONDITIONAL NAV:
                    if (_isDay3Special) {
                      // Day 3 Map 1/3 → Reflection 4.5
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Reflection4_5Page(
                            initialTimestamp: widget.initialTimestamp,
                            day: widget.day,
                            mapping: widget.mapping,
                          ),
                        ),
                      );
                    } else {
                      // Others → Decision Map 2
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DecisionMap2Page(
                            initialTimestamp: widget.initialTimestamp,
                            day: widget.day,
                            mapping: widget.mapping,
                          ),
                        ),
                      );
                    }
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
