// lib/steps/step2/decision_mapping_discussion/discussion_question6.dart
import 'package:flutter/material.dart';
import 'package:attempt1/steps/step2/decision_mapping_discussion/discussion_conclusion.dart';
import 'package:attempt1/models/decision_mapping_discussion.dart';
import 'package:attempt1/services/progress_service.dart';
import 'package:attempt1/services/step2_repository.dart';

class DecisionMappingDiscussionQuestion6Page extends StatefulWidget {
  final DateTime initialTimestamp;

  const DecisionMappingDiscussionQuestion6Page({
    super.key,
    required this.initialTimestamp,
  });

  @override
  State<DecisionMappingDiscussionQuestion6Page> createState() => _DecisionMappingDiscussionQuestion6PageState();
}

class _DecisionMappingDiscussionQuestion6PageState extends State<DecisionMappingDiscussionQuestion6Page> {
  final TextEditingController _responseController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discussion'),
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
                  '6 of 6',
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
                'How will you apply what you\'ve learned from decision mapping to future decisions?',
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
                child: TextField(
                  controller: _responseController,
                  textAlign: TextAlign.start,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    hintText: 'Write your response here...',
                    hintStyle: TextStyle(
                      color: Colors.grey,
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
              ),
              const SizedBox(height: 40),
              Center(
                child: _isSubmitting
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _isSubmitting = true;
                          });

                          // Save final answer
                          DecisionMappingDiscussion.instance.discussionAnswers['question6'] =
                              _responseController.text.trim();

                          try {
                            // Get or create session ID
                            final sessionId = await Step2Repository.instance.getOrCreateSessionId();
                            
                            // Submit to Firebase
                            await Step2Repository.instance.submitDecisionMappingDiscussion(sessionId);
                            
                            // Mark step as complete
                            await ProgressService.instance.completeStep('step2_decision_mapping_discussion');

                            if (context.mounted) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DecisionMappingDiscussionConclusionPage(
                                    initialTimestamp: widget.initialTimestamp,
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e')),
                              );
                            }
                          } finally {
                            if (mounted) {
                              setState(() {
                                _isSubmitting = false;
                              });
                            }
                          }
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
                            Text('Finish', style: TextStyle(color: Colors.white, fontSize: 16)),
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
