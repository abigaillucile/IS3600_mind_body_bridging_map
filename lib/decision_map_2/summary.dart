import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/services/pdf_service.dart';

class SummaryPage extends StatelessWidget {
  final DateTime initialTimestamp;

  const SummaryPage({super.key, required this.initialTimestamp});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MM/dd/yyyy').format(initialTimestamp);
    String formattedTime = DateFormat('hh:mm a').format(initialTimestamp);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 720,
          ), // tweak width as you like
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20), // moved padding here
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
                const SizedBox(height: 40),
                const Text(
                  'All your decisions, thoughts, and reflections are now complete.',
                  style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),

                // Buttons...
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    await PdfService.instance.downloadCombinedDiagramPdf();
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
                // const SizedBox(height: 20),
                // ElevatedButton(
                //   onPressed: () async {
                //     await PdfService.instance.downloadCombinedTextPdf();
                //   },
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: const Color(0xFF4682B4),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(10),
                //     ),
                //   ),
                //   child: const Text(
                //     'Download Text Report PDF',
                //     style: TextStyle(color: Colors.white, fontSize: 16),
                //   ),
                // ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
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
