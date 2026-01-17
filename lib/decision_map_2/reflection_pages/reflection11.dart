// lib/decision_map_2/reflection_pages/reflection11.dart
//
// ✅ UPDATED FILE (full page)
// What changed (clearly commented):
// 1) ✨ NEW: Day-3 override logic — if (day == 3 && (mapping == 1 || mapping == 3))
//    we swap the prompt text with a placeholder for your Day 3 copy.
// 2) 🔗 Keeps passing `day`/`mapping` through to SummaryPage (unchanged from your latest).
// 3) 💾 Saves answer to DecisionSession and persists via SessionRepository (same behavior).
// 4) 🧭 Marks mapping complete in ProgressService and routes back to the DayDetail flow via SummaryPage.

import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/summary.dart';
import 'package:attempt1/services/session_repository.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/services/progress_service.dart';

class Reflection11Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // Keep threading day/mapping
  final int day;
  final int mapping;

  const Reflection11Page({
    super.key,
    required this.initialTimestamp,
    required this.day,
    required this.mapping,
  });

  @override
  State<Reflection11Page> createState() => _Reflection11PageState();
}

class _Reflection11PageState extends State<Reflection11Page> {
  final TextEditingController _responseController = TextEditingController();

  // ✨ NEW: convenience for branching on difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2)
  bool get _isDay3Alt => (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ✨ NEW: Conditional prompt (replace placeholder with your Day 3 copy)
    final String prompt = _isDay3Alt
        ? 'Describe examples in your life where your impaired functioning thinking mode adversely influenced you:'
        : 'Is your decision-making ability better after you do the maps? Describe how:';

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
                  '7 of 7',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ✨ NEW: uses the conditional prompt text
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
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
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
                      fontSize: 18,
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
                  onPressed: () async {
                    // 💾 Save final reflection locally
                    DecisionSession.instance.reflections['reflection11'] =
                        _responseController.text.trim();

                    // Simple blocking loader
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      // 💾 Persist the session to backend
                      await SessionRepository.instance.submitCurrentSession();

                      // 🧭 Mark this mapping complete for gating/unlocks
                      await ProgressService.instance.complete(
                        widget.day,
                        widget.mapping,
                      );

                      // Close loader
                      if (context.mounted) Navigator.of(context).pop();

                      // 🔗 Navigate to Summary (which returns to Day detail)
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SummaryPage(
                              initialTimestamp: widget.initialTimestamp,
                              day: widget.day,         // ← keep threading
                              mapping: widget.mapping, // ← keep threading
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        Navigator.of(context).pop(); // close loader
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Could not save session: $e')),
                        );
                      }
                    }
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
                        'Finish',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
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
