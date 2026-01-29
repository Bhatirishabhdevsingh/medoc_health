import 'package:flutter/material.dart';
import '../core/pdf_service.dart';

class GstBillScreen extends StatefulWidget {
  final Map claim;
  const GstBillScreen({super.key, required this.claim});

  @override
  State<GstBillScreen> createState() => _GstBillScreenState();
}

class _GstBillScreenState extends State<GstBillScreen> {
  final title = TextEditingController(text: "Consultation Fees");
  final date = TextEditingController(text: "Oct 24, 2023");
  final base = TextEditingController(text: "1500");

  bool includeGst = true;
  double gstPercent = 18;

  double get baseValue => double.tryParse(base.text) ?? 0;
  double get gst => includeGst ? baseValue * gstPercent / 100 : 0;
  double get cgst => gst / 2;
  double get sgst => gst / 2;
  double get total => baseValue + gst;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.chevron_left, color: Colors.orange),
            label: const Text("Back", style: TextStyle(color: Colors.orange))),
        centerTitle: true,
        title: const Text("Add Bill",
            style: TextStyle(
                color: Color(0xFF001F3F), fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Column(
            children: const [
              CircleAvatar(
                radius: 32,
                backgroundColor: Color(0xFFFFF3E6),
                child: Icon(Icons.medical_services,
                    color: Colors.orange, size: 32),
              ),
              SizedBox(height: 8),
              Text("MEDOC HEALTH",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("MEDICAL INSURANCE CLAIM",
                  style: TextStyle(
                      color: Colors.grey, fontSize: 11, letterSpacing: 2)),
            ],
          ),
          const SizedBox(height: 20),
          label("Bill Title"),
          input(title),
          label("Date"),
          input(date, icon: Icons.calendar_today),
          label("Base Amount"),
          input(base, prefix: "₹"),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: const [
                  CircleAvatar(
                      backgroundColor: Color(0xFFFFF3E6),
                      child: Icon(Icons.receipt_long, color: Colors.orange)),
                  SizedBox(width: 10),
                  Text("Include GST",
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ]),
                Switch(
                    value: includeGst,
                    activeColor: Colors.orange,
                    onChanged: (v) => setState(() => includeGst = v)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          label("GST Percentage"),
          Row(
            children: [5, 12, 18].map((g) {
              final sel = gstPercent == g;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => gstPercent = g.toDouble()),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: sel ? Colors.orange : Colors.grey.shade300,
                          width: sel ? 2 : 1),
                      borderRadius: BorderRadius.circular(14),
                      color: sel ? Colors.orange.withOpacity(.1) : Colors.white,
                    ),
                    child: Center(
                      child: Text("$g%",
                          style: TextStyle(
                              color: sel ? Colors.orange : Colors.grey,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                row("Base Amount", "₹${baseValue.toStringAsFixed(2)}"),
                row("CGST (${gstPercent / 2}%)", "₹${cgst.toStringAsFixed(2)}"),
                row("SGST (${gstPercent / 2}%)", "₹${sgst.toStringAsFixed(2)}"),
                const Divider(),
                row("Final Total", "₹${total.toStringAsFixed(2)}",
                    bold: true, big: true),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: () async {
              final file = await PdfService.generate(
                  {...widget.claim, "total_amount": total, "status": "Billed"});

              if (file == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("PDF works only on Android app")),
                );
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("PDF Saved: ${file.path}")),
              );
            },
            child: const Text("Add to Claim",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),
          const Center(
              child: Text("Developed by Rishabhadev Singh",
                  style: TextStyle(color: Colors.grey, fontSize: 12))),
        ],
      ),
    );
  }

  Widget label(String t) => Padding(
        padding: const EdgeInsets.only(left: 4, top: 12, bottom: 6),
        child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget input(TextEditingController c, {String? prefix, IconData? icon}) {
    return TextField(
      controller: c,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        prefixText: prefix,
        suffixIcon: icon == null ? null : Icon(icon, size: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget row(String l, String v, {bool bold = false, bool big = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l,
              style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(v,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: big ? 18 : 14,
                  fontWeight: bold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }
}
