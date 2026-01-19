// lib/steps/step2/troubling_situation_discussion/discussion_instruction_page.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/step2/troubling_situation_discussion/discussion_question1.dart';
import 'package:attempt1/models/troubling_situation_discussion.dart';

/// Instruction page for Troubling Situation Discussion.
class TroublingSituationDiscussionInstructionPage extends StatefulWidget {
  const TroublingSituationDiscussionInstructionPage({super.key});

  @override
  State<TroublingSituationDiscussionInstructionPage> createState() => _TroublingSituationDiscussionInstructionPageState();
}

class _TroublingSituationDiscussionInstructionPageState extends State<TroublingSituationDiscussionInstructionPage> {
  late final DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = DateTime.now();
    TroublingSituationDiscussion.instance.timestamp = _initialTimestamp;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Troubling Situation Discussion'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: const Drawer(
        child: Column(children: [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'Troubling Situation Discussion',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 28,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'In this section, you will reflect on your troubling situation through a series of discussion questions. '
                    'Take your time to think deeply about each question and provide thoughtful responses.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Instructions:',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    '• Read each question carefully\n'
                    '• Take time to reflect before answering\n'
                    '• Be honest and specific in your responses\n'
                    '• There are no right or wrong answers',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TroublingSituationDiscussionQuestion1Page(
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
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Begin Discussion', style: TextStyle(color: Colors.white, fontSize: 16)),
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
        ),
      ),
    );
  }
}
