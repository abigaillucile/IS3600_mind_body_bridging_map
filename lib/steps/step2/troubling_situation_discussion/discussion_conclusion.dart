// lib/steps/step2/troubling_situation_discussion/discussion_conclusion.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/steps/step2/step2_overview_page.dart';
import 'package:attempt1/services/pdf_service.dart';

/// Conclusion page for Troubling Situation Discussion.
/// Shows completion message and provides PDF download.
class TroublingSituationDiscussionConclusionPage extends StatelessWidget {
  final DateTime initialTimestamp;

  const TroublingSituationDiscussionConclusionPage({
    super.key,
    required this.initialTimestamp,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MM/dd/yyyy').format(initialTimestamp);
    final formattedTime = DateFormat('hh:mm a').format(initialTimestamp);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Congratulations!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                const Text(
                  'You have completed the Troubling Situation Discussion.',
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Session started on: $formattedDate at $formattedTime',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () async {
                    // TODO: Create PDF service method for Troubling Situation Discussion
                    // For now, use placeholder - will need to extend PdfService
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('PDF download coming soon - PDF service needs extension'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4682B4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Download Discussion PDF',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    // Return to Step 2 Overview
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const Step2OverviewPage(),
                      ),
                      (route) => route.isFirst,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 153, 218),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Finish',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
