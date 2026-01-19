// lib/steps/step2/daily_thinking_modes/daily_thinking_summary.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/steps/step2/step2_overview_page.dart';
import 'package:attempt1/services/pdf_service.dart';

/// Summary page for Daily Thinking Modes completion.
/// Shows completion message and provides PDF download.
class DailyThinkingModesSummaryPage extends StatelessWidget {
  final DateTime initialTimestamp;

  const DailyThinkingModesSummaryPage({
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
                  'You have completed the Daily Thinking Modes and Activities exercise.',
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
                    // TODO: Create PDF service method for Daily Thinking Modes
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
                    'Download Diagram PDF',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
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
