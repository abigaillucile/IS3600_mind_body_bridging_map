// lib/decision_map_1/reflection_pages/reflection3.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/reflection_pages/reflection4.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection3Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ✅ carry day/mapping so later pages can branch for Day 3
  final int day;        // which day this mapping belongs to
  final int mapping;    // which mapping (1..3)

  const Reflection3Page({
    super.key,
    required this.initialTimestamp,
    required this.day,
    required this.mapping,
  });

  @override
  State<Reflection3Page> createState() => _Reflection3PageState();
}

class _Reflection3PageState extends State<Reflection3Page> {
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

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
                  '3 of $totalQuestions',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 PROMPT: same across days (no Day 3 special casing here)
              const Text(
                'List where and how your body is tense:',
                style: TextStyle(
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
                    // ✅ SAVE: works for all days
                    DecisionSession.instance.reflections['reflection3'] =
                        _responseController.text.trim();

                    // ✅ NAV: pass day/mapping to Reflection4 so it can branch to Reflection4_5 on Day 3
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection4Page(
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
