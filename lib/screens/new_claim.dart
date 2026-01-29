import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class NewClaimScreen extends StatefulWidget {
  const NewClaimScreen({super.key});

  @override
  State<NewClaimScreen> createState() => _NewClaimScreenState();
}

class _NewClaimScreenState extends State<NewClaimScreen> {
  final name = TextEditingController();
  final policy = TextEditingController();
  final amount = TextEditingController();
  bool loading = false;

  Future<void> submit() async {
    if (name.text.isEmpty || policy.text.isEmpty || amount.text.isEmpty) return;

    setState(() => loading = true);

    await SupabaseService.insertClaim({
      "patient_name": name.text,
      "policy_holder": policy.text,
      "total_amount": double.parse(amount.text),
      "status": "Submitted",
    });

    setState(() => loading = false);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Claim Form"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter claim details",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Please provide the patient and insurance information."),
            const SizedBox(height: 20),
            field("Full Patient Name", name, "Enter full name"),
            field("Insurance ID Number", policy, "e.g. MED-123456"),
            field("Estimated Claim Amount", amount, "₹ 0.00",
                keyboard: TextInputType.number),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10)),
              child: const Row(
                children: [
                  Icon(Icons.info, color: Colors.blue),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                        "Make sure the insurance ID matches the one on your card."),
                  )
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : submit,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Submit Claim"),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text("DEVELOPED BY RISHABHADEV SINGH",
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
            )
          ],
        ),
      ),
    );
  }

  Widget field(String label, TextEditingController c, String hint,
      {TextInputType keyboard = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: c,
          keyboardType: keyboard,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
