// lib/steps/step2/troubling_situation/troubling_situation_decision_page.dart
import 'package:flutter/material.dart';
import 'package:attempt1/models/troubling_situation_session.dart';
import 'package:attempt1/steps/step2/troubling_situation/troubling_situation_thought_page_1.dart';
import 'package:attempt1/services/progress_service.dart';

class TroublingSituationDecisionPage extends StatefulWidget {
  final DateTime? initialTimestamp;

  const TroublingSituationDecisionPage({
    super.key,
    this.initialTimestamp,
  });

  @override
  State<TroublingSituationDecisionPage> createState() => _TroublingSituationDecisionPageState();
}

class _TroublingSituationDecisionPageState extends State<TroublingSituationDecisionPage> {
  final TextEditingController _decisionController = TextEditingController();
  late DateTime _initialTimestamp;

  @override
  void initState() {
    super.initState();
    _initialTimestamp = widget.initialTimestamp ?? DateTime.now();
    
    // Set timestamp in session
    TroublingSituationSession.instance.timestamp = _initialTimestamp;
    
    // Guard: check if step is unlocked
    final unlocked = ProgressService.instance.isStepUnlocked('step2_troubling_situation_map');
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
    const String prompt =
        'Think of a troubling situation you are currently facing. Type it in the oval below. '
        'Work quickly, without self-editing or any judgment.';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Troubling Situation Map 1'),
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
                      const Text(
                        'Troubling Situation',
                        style: TextStyle(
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
                          hintText: 'Write your troubling situation here...',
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
                    TroublingSituationSession.instance.decisionText =
                        _decisionController.text;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TroublingSituationThoughtPage1(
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
