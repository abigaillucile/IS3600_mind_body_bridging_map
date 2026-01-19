// lib/steps/step2/troubling_situation/troubling_situation_map1.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/step2/troubling_situation/troubling_situation_decision_page.dart';

/// Troubling Situation Map 1 intro page - similar structure to DecisionMap1
class TroublingSituationMap1 extends StatefulWidget {
  const TroublingSituationMap1({super.key});

  @override
  State<TroublingSituationMap1> createState() => _TroublingSituationMap1State();
}

class _TroublingSituationMap1State extends State<TroublingSituationMap1> {
  // Keep a stable timestamp for this mapping flow
  late final DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    const String introText =
        "Welcome! In this exercise, you will work through a troubling situation using mind-body mapping. "
        "The importance of the troubling situation you choose doesn't matter. In fact, it helps to include a variety of situations, "
        "from mundane to very significant. The aim of mind-body mapping is not to strive for a perfect outcome, mindfulness, or a quiet mind, "
        "but rather to do the exercises and gain awareness of your dominant thinking mode. The transformative power of this training comes from "
        "consistently doing mind-body mapping exercises and recognizing the signs of your impaired functioning thinking mode. "
        "These scientifically designed exercises, done consistently, will automatically rewire your brain, liberate your innate decision-making abilities, "
        "and optimize your performance in daily activities. When you are ready to begin, click \"Continue\".";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Troubling Situation Map 1'),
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
              Text(
                introText,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 50),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TroublingSituationDecisionPage(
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
                        'Continue',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      SizedBox(width: 6),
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
