// lib/decision_map_1/decision_map1.dart
import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/decision_page.dart';

/// Decision Map 1 — minimal page to match Decision Map 2 styling.
/// - Uses app text theme (bodyLarge) so it inherits your Map 2 look.
/// - Scrollable, padded body.
/// - Bottom "Continue" button routes to DecisionPage with timestamp.
class DecisionMap1Page extends StatefulWidget {
  const DecisionMap1Page({
    super.key,
    required this.day,
    required this.mapping,
  });

  final int day;
  final int mapping;

  @override
  State<DecisionMap1Page> createState() => _DecisionMap1PageState();
}

class _DecisionMap1PageState extends State<DecisionMap1Page> {
  late final DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision Map 1'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
       drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Welcome! A reminder before you begin: When you're doing the exercises, the importance of the decision that you choose to work on doesn't matter. In fact, it helps to include a variety of decisions as they arise in your life, from mundane to very significant. The aim of mind-body mapping is not to strive for a perfect outcome, mindfulness, or a quiet mind, but rather to do the exercises and gain awareness of your dominant thinking mode. The transformative power of this training comes from consistently doing mind-body mapping exercises and recognizing the signs of your impaired functioning thinking mode. These scientifically designed exercises, done consistently, will automatically rewire your brain, liberate your innate decision-making abilities, and optimize your performance in daily activities. When you are ready to begin, click \"Continue\".",
                style: TextStyle(color: Colors.black, fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,)
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => DecisionPage(
                      day: widget.day,
                      mapping: widget.mapping,
                      initialTimestamp: _initialTimestamp,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4999DA),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Continue', style: TextStyle(color: Colors.white, fontSize: 16)),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
