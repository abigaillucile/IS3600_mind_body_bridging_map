// lib/decision_map_2/summary.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:attempt1/services/pdf_service.dart';
import 'package:attempt1/days/day_detail_page.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/models/score_result.dart';
import 'package:attempt1/services/aws_api_service.dart';

class SummaryPage extends StatefulWidget {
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
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  ScoreResult? _scoreResult;
  bool _isScoring = false;

  @override
  void initState() {
    super.initState();
    _computeScore();
  }

  Future<void> _computeScore() async {
    setState(() {
      _isScoring = true;
    });

    final session = DecisionSession.instance;
    final reflections = session.reflections;

    // Helper to join multiple reflection answers into one text block.
    String _joinTexts(List<String> keys) {
      return keys
          .map((k) => reflections[k] ?? '')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .join('\n\n');
    }

    // Questions 1–4 = pre, 5–11 = post (per your note).
    final preText = _joinTexts([
      'reflection1',
      'reflection2',
      'reflection3',
      'reflection4',
    ]);

    final postText = _joinTexts([
      'reflection5',
      'reflection6',
      'reflection7',
      'reflection8',
      'reflection9',
      'reflection10',
      'reflection11',
    ]);

    try {
      final result = await AwsApiService.instance.scoreReflection(
        preText: preText,
        postText: postText,
      );

      if (!mounted) return;
      setState(() {
        _scoreResult = result;
      });
    } catch (e) {
      // For now, just swallow the error; you can add a SnackBar/log later.
    } finally {
      if (mounted) {
        setState(() {
          _isScoring = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        DateFormat('MM/dd/yyyy').format(widget.initialTimestamp);
    final formattedTime =
        DateFormat('hh:mm a').format(widget.initialTimestamp);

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

                const SizedBox(height: 30),

                // 🔢 Reflection score section
                if (_isScoring && _scoreResult == null) ...[
                  const SizedBox(height: 10),
                  const CircularProgressIndicator(),
                  const SizedBox(height: 10),
                  const Text(
                    'Calculating reflection change...',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ] else if (_scoreResult != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    'Reflection score: ${_scoreResult!.scorePercent}%',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Change classification: ${_scoreResult!.changeCategory}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],

                const SizedBox(height: 50),

                // ✅ PDF button (unchanged behavior, just using widget.day/mapping)
                ElevatedButton(
                  onPressed: () async {
                    // Difficulty maps (Day 3 Maps 1 & 3, or Day 5 Map 2) use "Difficulty"; all others use "Decision"
                    final bool isDay3Special = ((widget.day == 3) &&
                        (widget.mapping == 1 || widget.mapping == 3)) || (widget.day == 5 && widget.mapping == 2);
                    await PdfService.instance.downloadCombinedDiagramPdf(
                      day: widget.day,
                      mapping: widget.mapping,
                      name: null, // supply a name here if/when you collect it
                      centerLabel:
                          isDay3Special ? 'Difficulty' : 'Decision',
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
                      MaterialPageRoute(
                          builder: (_) => DayDetailPage(day: widget.day)),
                      (route) => route.isFirst,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 73, 153, 218),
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
