import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/reflection_pages/reflection6.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection5Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ↓ added
  final int day;
  final int mapping;

  const Reflection5Page({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← added
    required this.mapping,   // ← added
  });

  @override
  State<Reflection5Page> createState() => _Reflection5PageState(); // ← fixed name
}

class _Reflection5PageState extends State<Reflection5Page> {        // ← fixed name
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
      drawer: Drawer(child: Column(children: const [DrawerHeader(child: Text('Menu'))])),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  '1 of 7',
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
                'Is your mind cluttered or clear?',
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
                    DecisionSession.instance.reflections['reflection5'] =
                        _sliderLabels[_sliderValue] ?? '';

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection6Page(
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
