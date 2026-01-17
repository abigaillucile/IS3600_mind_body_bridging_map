// lib/decision_map_1/decision_page.dart
import 'package:flutter/material.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/decision_map_1/thought_page_1.dart';
import 'package:attempt1/services/progress_service.dart';

class DecisionPage extends StatefulWidget {
  const DecisionPage({
    super.key,
    required this.day,
    required this.mapping,
    this.initialTimestamp,
  });

  final int day;
  final int mapping;
  final DateTime? initialTimestamp;

  @override
  State<DecisionPage> createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  final TextEditingController _decisionController = TextEditingController();
  late DateTime _initialTimestamp;

  // ***** (existing) Helper: Difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2) trigger special copy *****
  bool get _isDay3Special =>
      (widget.day == 3 && (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);

  @override
  void initState() {
    super.initState();
    _initialTimestamp = widget.initialTimestamp ?? DateTime.now();

    // Guard: prevent out-of-order access (required)
    final unlocked =
        ProgressService.instance.isUnlocked(widget.day, widget.mapping);
    if (!unlocked) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('That step is locked.')));
        Navigator.pop(context);
      });
    }
  }

  @override
  void dispose() {
    _decisionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // (existing) Default vs Day 3 prompt
    const String defaultDecisionPrompt =
        'Think of a current decision that you have to make. Type it in the oval below. '
        'Work quickly, without self-editing or any judgment.';
    const String day3DecisionPrompt =
        'Think of the difficulties you are having doing the maps three times a day. Type your main difficulty (e.g., too busy) in the oval below. Work quickly, without self-editing or any judgment.';
    final String prompt =
        _isDay3Special ? day3DecisionPrompt : defaultDecisionPrompt;

    // ***** NEW (minimal): conditionally swap the bubble label + hint *****
    final String bubbleLabel = _isDay3Special ? 'Difficulty' : 'Decision'; // ← CHANGED
    final String bubbleHint =                                                          // ← CHANGED
        _isDay3Special ? 'Write your difficulty here...' : 'Write your decision here...';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Map 1'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(children: const [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // (existing) Prompt now uses the chosen 'prompt'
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
              Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 20.0,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDDDDD),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ***** CHANGED: was const Text('Decision'); now uses variable label *****
                      Text( // ← CHANGED
                        bubbleLabel, // ← CHANGED
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: 'Karla',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _decisionController,
                        textAlign: TextAlign.center,
                        maxLines: null,
                        decoration: InputDecoration(
                          // ***** CHANGED: dynamic hint text *****
                          hintText: bubbleHint, // ← CHANGED
                          hintStyle: TextStyle(
                            color: Colors.grey.shade600,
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
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    DecisionSession.instance.decisionText =
                        _decisionController.text;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThoughtPage(
                          day: widget.day,
                          mapping: widget.mapping,
                          decisionText: _decisionController.text,
                          initialTimestamp: _initialTimestamp,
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
                        'Next Step',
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
