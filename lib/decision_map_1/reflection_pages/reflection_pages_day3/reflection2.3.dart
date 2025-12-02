import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/reflection_pages/reflection_pages_day3/reflection3.3.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection2_3Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ↓ added
  final int day;
  final int mapping;

  const Reflection2_3Page({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← added
    required this.mapping,   // ← added
  });

  @override
  State<Reflection2_3Page> createState() => _Reflection2_3PageState();
}

class _Reflection2_3PageState extends State<Reflection2_3Page> {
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(child: Column(children: [DrawerHeader(child: Text('Menu'))])),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  '2 of 4',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                        Text('Tense', style: TextStyle(fontSize: 14, color: Colors.black54)),
                        Text('Relaxed', style: TextStyle(fontSize: 14, color: Colors.black54)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    DecisionSession.instance.reflections['reflection2'] =
                        _sliderLabels[_sliderValue] ?? '';

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection3_3Page(
                          initialTimestamp: widget.initialTimestamp,
                          day: widget.day,           // ← pass through
                          mapping: widget.mapping,   // ← pass through
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
