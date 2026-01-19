// lib/steps/step2/daily_thinking_modes/daily_thinking_reflection_pages/reflection1.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/step2/daily_thinking_modes/daily_thinking_reflection_pages/reflection2.dart';
import 'package:attempt1/models/daily_thinking_modes_session.dart';

class DailyThinkingModesReflection1Page extends StatefulWidget {
  final DateTime initialTimestamp;

  const DailyThinkingModesReflection1Page({
    super.key,
    required this.initialTimestamp,
  });

  @override
  State<DailyThinkingModesReflection1Page> createState() => _DailyThinkingModesReflection1PageState();
}

class _DailyThinkingModesReflection1PageState extends State<DailyThinkingModesReflection1Page> {
  double _sliderValue = 3.0;
  final Map<double, String> _sliderLabels = {
    1.0: 'Cluttered',
    2.0: 'Mostly Cluttered',
    3.0: 'Neutral',
    4.0: 'Mostly Clear',
    5.0: 'Clear',
  };

  @override
  Widget build(BuildContext context) {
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
                  '1 of 3',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Is your mind cluttered or clear?',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 30),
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
                        setState(() => _sliderValue = newValue);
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
                    // Save slider value (as string label)
                    DailyThinkingModesSession.instance.reflections['reflection1'] =
                        _sliderLabels[_sliderValue]!;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DailyThinkingModesReflection2Page(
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
            ],
          ),
        ),
      ),
    );
  }
}
