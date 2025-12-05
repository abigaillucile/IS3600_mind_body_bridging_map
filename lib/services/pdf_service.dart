// lib/services/pdf_service.dart
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:file_saver/file_saver.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/models/score_result.dart';
import 'package:intl/intl.dart';

class PdfService {
  PdfService._();
  static final PdfService instance = PdfService._();

  /// Generate and download the "Map Pair" PDF for the just-finished flow.
  /// Backwards compatible: can be called with no args.
  /// - [day], [mapping], [name] are optional; if null they render as "—".
  /// - [centerLabel] controls "Decision" vs "Difficulty" label above both maps.
  Future<void> downloadCombinedDiagramPdf({
    int? day,
    int? mapping,
    String? name,
    String centerLabel = 'Decision / Difficulty',
    ScoreResult? scoreResult,
  }) async {
    final session = DecisionSession.instance;

    final DateTime pdfGeneratedAt = DateTime.now(); // ⟵ declare it
    final String pdfGeneratedAtStr = DateFormat(
      'MM/dd/yyyy hh:mm a',
    ).format(pdfGeneratedAt); // optional pretty string

    final pdf = pw.Document();

    // App brand color (#4682B4) and simple type scale
    const int _appBlueInt = 0xFF4682B4;
    final appBlue = PdfColor.fromInt(_appBlueInt);

    final hMain = pw.TextStyle(
      fontSize: 22,
      fontWeight: pw.FontWeight.bold,
      color: appBlue,
    );
    final hMap = pw.TextStyle(
      fontSize: 20,
      fontWeight: pw.FontWeight.bold,
      color: appBlue,
    );
    final hSection = pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold);
    final body = pw.TextStyle(fontSize: 12);
    final faint = PdfColors.grey600;

    String _dashIfEmpty(String? s) =>
        (s != null && s.trim().isNotEmpty) ? s.trim() : '—';

    // Decide reflection groupings:
    // Map 1: 1..4 + optional 4_5 (if present in the data)
    final List<String> map1RefKeys = [
      'reflection1',
      'reflection2',
      'reflection3',
      'reflection4',
      if (session.reflections.containsKey('reflection4_5')) 'reflection4_5',
    ];

    // Map 2: 5..11 (whatever exists will render; missing show as empty/dash)
    final List<String> map2RefKeys = [
      'reflection5',
      'reflection6',
      'reflection7',
      'reflection8',
      'reflection9',
      'reflection10',
      'reflection11',
    ];

    /// Personal Info row helper (uses colon in header, values with dashes if empty)
    pw.Widget _infoRow(String label, String? value) {
      return pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(width: 100, child: pw.Text('$label:', style: hSection)),
          pw.SizedBox(width: 8),
          pw.Expanded(child: pw.Text(_dashIfEmpty(value), style: body)),
        ],
      );
    }

    /// A rounded box with a label (used for reflection answers)
    pw.Widget _reflectionBox(String label, String value) {
      return pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: faint, width: 1),
          borderRadius: pw.BorderRadius.circular(8),
        ),
        padding: const pw.EdgeInsets.all(10),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(label, style: hSection.copyWith(color: appBlue)),
            pw.SizedBox(height: 6),
            pw.Text(_dashIfEmpty(value), style: body),
          ],
        ),
      );
    }

    /// Bulleted list for thoughts
    pw.Widget _bulletedThoughts(String title, List<String> thoughts) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(title, style: hSection),
          pw.SizedBox(height: 6),
          if (thoughts.isEmpty)
            pw.Text('—', style: body)
          else
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: thoughts
                  .map((t) => pw.Bullet(text: _dashIfEmpty(t), style: body))
                  .toList(),
            ),
        ],
      );
    }

    /// Render one map section (Map 1 or Map 2)
    pw.Widget _mapSection({
      required String mapTitle,
      required List<String> thoughts,
      required List<String> reflectionKeys,
      required int reflectionStartNumber, // numbering label prefix
    }) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // MAP heading – the biggest section headers on the page
          pw.Text(mapTitle, style: hMap),
          pw.SizedBox(height: 10),

          // Thoughts
          _bulletedThoughts('Thoughts', thoughts),
          pw.SizedBox(height: 14),

          // Reflections (ONE PER LINE)
          pw.Text('Reflections', style: hSection),
          pw.SizedBox(height: 6),

          // ⬇️ This Column replaces the previous Wrap ⬇️
          pw.Column(
            crossAxisAlignment:
                pw.CrossAxisAlignment.stretch, // let boxes fill width
            children: [
              for (int i = 0; i < reflectionKeys.length; i++)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 10),
                  child: _reflectionBox(
                    // e.g., "1.", "2.", "3.", ... "4.5." if you’ve preinserted that key
                    '${reflectionStartNumber + i}.',
                    session.reflections[reflectionKeys[i]] ?? '',
                  ),
                ),
            ],
          ),
        ],
      );
    }

    // MAIN PAGE
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.symmetric(horizontal: 40, vertical: 36),
        build: (context) => [
          // Main centered header
          pw.Center(child: pw.Text('Active Decision-Making Map', style: hMain)),
          pw.SizedBox(height: 10),

          // Personal Information (with colons)
          pw.Text('Personal Information', style: hSection),
          pw.SizedBox(height: 6),
          pw.Text(
            'Name: ______________________________________',
            style: hSection,
          ),
          _infoRow('Day', day?.toString()),
          _infoRow('Mapping', mapping?.toString()),
          _infoRow('PDF Generated', pdfGeneratedAtStr),

          pw.SizedBox(height: 16),

          // Decision/Difficulty (single place above both maps)
          pw.Text(centerLabel, style: hSection),
          pw.SizedBox(height: 6),
          pw.Container(
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: faint, width: 1),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            padding: const pw.EdgeInsets.all(10),
            child: pw.Text(_dashIfEmpty(session.decisionText), style: body),
          ),

          // Optional Reflection Score section (if provided)
          if (scoreResult != null) ...[
            pw.SizedBox(height: 16),
            pw.Text('Reflection Score', style: hSection),
            pw.SizedBox(height: 6),
            pw.Text(
              'Score: ${scoreResult.scorePercent}%',
              style: body,
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Change classification: ${scoreResult.changeCategory}',
              style: body,
            ),
          ],

          pw.SizedBox(height: 20),

          // MAP 1 section
          _mapSection(
            mapTitle: 'MAP 1',
            thoughts: session.thoughts1,
            reflectionKeys: map1RefKeys,
            reflectionStartNumber: 1,
          ),

          pw.SizedBox(height: 22),

          // MAP 2 section
          _mapSection(
            mapTitle: 'MAP 2',
            thoughts: session.thoughts2,
            reflectionKeys: map2RefKeys,
            // number continues after Map 1’s last reflection
            reflectionStartNumber: 1 + map1RefKeys.length,
          ),
        ],
      ),
    );

    // Save the PDF
    final fileName = _generateFileName('Diagram');
    final bytes = await pdf.save();
    await FileSaver.instance.saveFile(
      name: fileName,
      bytes: bytes,
      fileExtension: 'pdf',
      mimeType: MimeType.pdf,
    );
  }

  String _generateFileName(String type) {
    final ts = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '')
        .replaceAll('-', '');
    return 'ADM_Session_${ts}_type.pdf';
    // Example: ADM_Session_20251204T130956.414_Diagram.pdf
  }
}
