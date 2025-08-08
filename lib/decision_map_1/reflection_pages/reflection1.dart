import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/decision_map_1/reflection_pages/reflection2.dart';
import 'package:attempt1/models/decision_session.dart';

class Reflection1Page extends StatefulWidget {
  final DateTime initialTimestamp;

  const Reflection1Page({super.key, required this.initialTimestamp});

  @override
  State<Reflection1Page> createState() => _Reflection1PageState();
}

class _Reflection1PageState extends State<Reflection1Page> {
  // Use a double for the slider value, initialized to the middle point.
  double _sliderValue = 3.0;
  // A map to get the label for each integer value of the slider.
  final Map<double, String> _sliderLabels = {
    1.0: 'Cluttered',
    2.0: 'Mostly Cluttered',
    3.0: 'Neutral',
    4.0: 'Mostly Clear',
    5.0: 'Clear',
  };

  @override
  void dispose() {
    // There's no controller to dispose of for the slider,
    // but good practice to keep this here if other controllers are added.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat(
      'MM/dd/yyyy',
    ).format(widget.initialTimestamp);
    String formattedTime = DateFormat(
      'hh:mm a',
    ).format(widget.initialTimestamp);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
        // toolbarHeight: 90.0,
        // backgroundColor: const Color(0xFF4682B4),
        // centerTitle: true,
        // title: const Padding(
        //   padding: EdgeInsets.only(top: 30.0),
        //   child: Text(
        //     'Reflection',
        //     textAlign: TextAlign.center,
        //     style: TextStyle(
        //       color: Colors.white,
        //       fontSize: 25,
        //       fontFamily: 'Karla',
        //       fontWeight: FontWeight.w400,
        //     ),
        //   ),
        // ),
      ),
      drawer: Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Question Number - NOW CENTERED
              Center(
                child: const Text(
                  '1 of 4',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Question Prompt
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
              // --- START SLIDER REPLACEMENT ---
              Container(
                // The same container styling as the original text box
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                  // border: Border.all(color: Colors.grey.shade400),
                ),
                child: Column(
                  children: [
                    // A Text widget to show the current selected label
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
                      // The 'divisions' property makes the slider "snap"
                      // to discrete integer values. 5 points means 4 divisions.
                      divisions: 4,
                      // The 'label' property shows a tooltip when dragging.
                      onChanged: (double newValue) {
                        setState(() {
                          _sliderValue = newValue;
                        });
                      },
                      activeColor: const Color(0xFF4682B4),
                      inactiveColor: Colors.grey.shade50,
                    ),
                    // Row to show "Cluttered" and "Clear" labels at the ends
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Cluttered',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                        Text(
                          'Clear',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // --- END SLIDER REPLACEMENT ---
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    DecisionSession.instance.reflections['reflection1'] =
                        _sliderLabels[_sliderValue] ?? '';

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Reflection2Page(
                          initialTimestamp: widget.initialTimestamp,
                        ),
                      ),
                    );
                  },
                  // next step button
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
                        'Next Question',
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
