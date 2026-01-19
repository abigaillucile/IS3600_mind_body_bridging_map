// lib/decision_map_2/summary.dart  (or your current path)
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/services/pdf_service.dart';
import 'package:attempt1/days/day_detail_page.dart';

class SummaryPage extends StatelessWidget {
  final DateTime initialTimestamp;

  // ↓ added
  final int day;
  final int mapping;

  const SummaryPage({
    super.key,
    required this.initialTimestamp,
    required this.day,       // ← added
    required this.mapping,   // ← added
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MM/dd/yyyy').format(initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(initialTimestamp);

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
                  'You have completed your Active-Decision Making Workbook.',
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

                // ✅ CHANGED: PDF button now passes day/mapping and correct center label
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    // Difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2) use "Difficulty"; all others use "Decision"
                    final bool isDay3Special = ((widget.day == 3) &&
                        (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);
                    await PdfService.instance.downloadCombinedDiagramPdf(
                      day: day,
                      mapping: mapping,
                      name: null, // supply a name here if/when you collect it
                      centerLabel: isDay3Special ? 'Difficulty' : 'Decision',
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
                    // Return to the Day detail you came from
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => DayDetailPage(day: day)),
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
