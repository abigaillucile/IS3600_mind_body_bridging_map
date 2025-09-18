import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:file_saver/file_saver.dart';
import 'package:attempt1/models/decision_session.dart';

class PdfService {
  PdfService._();
  static final PdfService instance = PdfService._();

  /// Generates and downloads the Diagram Layout PDF
  Future<void> downloadCombinedDiagramPdf() async {
    final session = DecisionSession.instance;

    final pdf = pw.Document();

    // Map 1 Diagram Page
    pdf.addPage(
      pw.Page(
        build: (context) => _buildDiagramPage(
          title: 'Map 1',
          decision: session.decisionText,
          timestamp: session.timestamp,
          thoughts: session.thoughts1,
          reflections: session.reflections,
          reflectionKeys: ['reflection1', 'reflection2', 'reflection3', 'reflection4'],
        ),
      ),
    );

    // Map 2 Diagram Page
    pdf.addPage(
      pw.Page(
        build: (context) => _buildDiagramPage(
          title: 'Map 2',
          decision: session.decisionText,
          timestamp: session.timestamp,
          thoughts: session.thoughts2,
          reflections: session.reflections,
          reflectionKeys: ['reflection5', 'reflection6', 'reflection7', 'reflection8'],
        ),
      ),
    );

    // Save the PDF
    final fileName = _generateFileName('Diagram');
    final bytes = await pdf.save();
    await FileSaver.instance.saveFile(name: fileName,
  bytes: bytes,
  fileExtension: 'pdf',
  mimeType: MimeType.pdf,);
  }

  // /// Generates and downloads the Text Report PDF
  // Future<void> downloadCombinedTextPdf() async {
  //   final session = DecisionSession.instance;

  //   final pdf = pw.Document();

  // //   // Add the Text Report Page
  //   pdf.addPage(
  //     pw.MultiPage(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (context) => [
  //         _buildTextReportSection(
  //           title: 'Session Info',
  //           content: [
  //             'Decision: ${session.decisionText}',
  //             'Date: ${session.timestamp?.toIso8601String() ?? 'N/A'}',
  //           ],
  //         ),
  //         _buildTextReportSection(
  //           title: 'Map 1',
  //           content: [
  //             'Thoughts:',
  //             ...session.thoughts1.map((thought) => '- $thought'),
  //             'Reflections:',
  //             ...['1', '2', '3', '4'].map((key) => '$key. ${session.reflections[key] ?? ''}'),
  //           ],
  //         ),
  //         _buildTextReportSection(
  //           title: 'Map 2',
  //           content: [
  //             'Thoughts:',
  //             ...session.thoughts2.map((thought) => '- $thought'),
  //             'Reflections:',
  //             ...['5', '6', '7', '8'].map((key) => '${(int.parse(key) - 4)}. ${session.reflections[key] ?? ''}'),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );

  //   // Save the PDF
  //   final fileName = _generateFileName('Report');
  //   final bytes = await pdf.save();
  //   await FileSaver.instance.saveFile(name: fileName, bytes: bytes,
  // fileExtension: 'pdf',
  // mimeType: MimeType.pdf,);
  // }

  /// Helper method to build a diagram page
  pw.Widget _buildDiagramPage({
    required String title,
    required String decision,
    required DateTime? timestamp,
    required List<String> thoughts,
    required Map<String, String> reflections,
    required List<String> reflectionKeys,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue,
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Text('Decision: $decision'),
        pw.Text('Date: ${timestamp?.toIso8601String() ?? 'N/A'}'),
        pw.SizedBox(height: 20),
        pw.Text('Thoughts:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        pw.Wrap(
          children: thoughts.map((thought) => pw.Text('- $thought')).toList(),
        ),
        pw.SizedBox(height: 20),
        pw.Text('Reflections:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        pw.Column(
          children: reflectionKeys
              // .map((key) => pw.Text('${key.replaceAll('reflection', '')}. ${reflections[key] ?? ''}'))
              .asMap()
              .entries
              .map((entry) {
                final idx = entry.key;          // 0..3
                final key = entry.value;        // reflectionN
                final val = reflections[key] ?? '';
                return pw.Text('${idx + 1}. $val');
                })
              .toList(),
        ),
      ],
    );
  }

  // /// Helper method to build a text report section
  // pw.Widget _buildTextReportSection({
  //   required String title,
  //   required List<String> content,
  // }) {
  //   return pw.Column(
  //     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //     children: [
  //       pw.Text(
  //         title,
  //         style: pw.TextStyle(
  //           fontSize: 18,
  //           fontWeight: pw.FontWeight.bold,
  //           color: PdfColors.blue,
  //         ),
  //       ),
  //       pw.SizedBox(height: 10),
  //       ...content.map((line) => pw.Text(line)),
  //       pw.SizedBox(height: 20),
  //     ],
  //   );
  // }

  /// Helper method to generate a file name
  String _generateFileName(String type) {
    final timestamp = DateTime.now().toIso8601String().replaceAll(':', '').replaceAll('-', '');
    return 'ADM_Session_${timestamp}_$type.pdf';
  }
}