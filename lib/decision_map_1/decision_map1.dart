import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_1/decision_page.dart';

class DecisionMap1Page extends StatefulWidget {
  const DecisionMap1Page({super.key}); // ← no required args
  @override
  State<DecisionMap1Page> createState() => _DecisionMap1PageState();
}

class _DecisionMap1PageState extends State<DecisionMap1Page> {
  late DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = DateTime.now(); // ← create timestamp here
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
        child: Column(children: const [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              RichText(
                textAlign: TextAlign.left,
                text: const TextSpan(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Karla',
                    fontWeight: FontWeight.w400, // default
                  ),
                  children: [
                    // Bold 1
                    TextSpan(
                      text: 'Welcome! A reminder before you begin:\n',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    // Normal lead-in
                    TextSpan(text: 'When you’re doing the exercises, '),

                    // Bold 2
                    TextSpan(
                      text:
                          'the importance of the decision that you choose to work on doesn’t matter.',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    // Normal body
                    TextSpan(
                      text:
                          ' In fact, it helps to include a variety of decisions as they arise in your life, from mundane to very significant. The aim of mind-body mapping is not to strive for a perfect outcome, mindfulness, or a quiet mind, but rather to do the exercises and gain awareness of your dominant thinking mode. The transformative power of this training comes from consistently doing mind-body mapping exercises and recognizing the signs of your impaired functioning thinking mode. These scientifically designed exercises, done consistently, will automatically rewire your brain, liberate your innate decision-making abilities, and optimize your performance in daily activities. ',
                    ),

                    // Bold 3
                    TextSpan(
                      text: 'When you are ready to begin, click “continue.”',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Center(
            child: ElevatedButton(
              onPressed: () {
                // ← pass the timestamp to DecisionPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DecisionPage(initialTimestamp: _initialTimestamp),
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
