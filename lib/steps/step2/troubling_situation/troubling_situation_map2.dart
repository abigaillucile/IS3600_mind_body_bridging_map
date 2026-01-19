// lib/steps/step2/troubling_situation/troubling_situation_map2.dart
import 'package:flutter/material.dart';
import 'package:attempt1/models/troubling_situation_session.dart';
import 'package:attempt1/steps/step2/troubling_situation/troubling_situation_thought_page_2.dart';

class TroublingSituationMap2 extends StatefulWidget {
  final DateTime initialTimestamp;
  final String? decisionText;

  const TroublingSituationMap2({
    super.key,
    required this.initialTimestamp,
    this.decisionText,
  });

  @override
  State<TroublingSituationMap2> createState() => _TroublingSituationMap2State();
}

class _TroublingSituationMap2State extends State<TroublingSituationMap2> {
  String get _instructionText {
    return 'Before you continue, open yourself to your senses. Listen to background sounds, '
        'experience your body\'s pressure on your seat, feel your feet on the floor, and '
        'notice your fingers as you hold your phone. If you have thoughts, gently return to '
        'listening to background sounds and tuning in to your senses. Once you feel settled, '
        'transition to the next page and start writing whatever comes to mind about the troubling situation '
        'in the thought boxes. Watch the words appear on the screen, keep feeling the phone in '
        'your hand, and listen to any background sounds. Write for a couple of minutes.';
  }

  @override
  Widget build(BuildContext context) {
    final decisionToPass = widget.decisionText ?? TroublingSituationSession.instance.decisionText;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Troubling Situation Map 2'),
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
                _instructionText,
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TroublingSituationThoughtPage2(
                          decisionText: decisionToPass,
                          initialTimestamp: widget.initialTimestamp,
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
