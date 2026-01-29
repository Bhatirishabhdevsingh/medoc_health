import 'dart:io';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class PdfService {
  static Future<File?> generate(Map claim) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (_) => pw.Column(children: [
          pw.Text("MEDOC HEALTH", style: pw.TextStyle(fontSize: 22)),
          pw.SizedBox(height: 10),
          pw.Text("Patient: ${claim['patient_name']}"),
          pw.Text("Amount: ₹${claim['total_amount']}"),
          pw.Text("Status: ${claim['status']}"),
        ]),
      ),
    );

    // ❗ WEB par file system nahi hota
    if (kIsWeb) return null;

    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      "${dir.path}/claim_${DateTime.now().millisecondsSinceEpoch}.pdf",
    );

    await file.writeAsBytes(await pdf.save());
    return file;
  }
}
