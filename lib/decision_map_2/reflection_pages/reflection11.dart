import 'package:flutter/material.dart';
import 'package:attempt1/decision_map_2/summary.dart';
import 'package:attempt1/services/session_repository.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/services/progress_service.dart'; // ← added

class Reflection11Page extends StatefulWidget {
  final DateTime initialTimestamp;

  // ↓ added
  final int day;
  final int mapping;

  const Reflection11Page({
    super.key,
    required this.initialTimestamp,
    required this.day, // ← added
    required this.mapping, // ← added
  });

  @override
  State<Reflection11Page> createState() => _Reflection11PageState(); // ← fixed
}

class _Reflection11PageState extends State<Reflection11Page> {
  // ← fixed
  final TextEditingController _responseController = TextEditingController();

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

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
                  '7 of 7',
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
                'Is your decision-making ability better after you do the maps? Describe how:',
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
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _responseController,
                  textAlign: TextAlign.start,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    hintText: 'Write your response here...',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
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
              ),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    // Save final reflection answer locally.
                    DecisionSession.instance.reflections['reflection11'] =
                        _responseController.text.trim();

                    // Blocking loader.
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) =>
                          const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      // Persist session to backend.
                      await SessionRepository.instance.submitCurrentSession();

                      // Mark this mapping complete for gating (local unlocks).
                      await ProgressService.instance.complete(
                        widget.day,
                        widget.mapping,
                      );

                      // Close loader.
                      if (context.mounted) Navigator.of(context).pop();

                      // Go to Summary.
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SummaryPage(
                              initialTimestamp: widget.initialTimestamp,
                              day: widget.day, // ← add
                              mapping: widget.mapping,
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        Navigator.of(context).pop(); // close loader
                      }
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Could not save session: $e')),
                        );
                      }
                    }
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
                        'Finish',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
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
