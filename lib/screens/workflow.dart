import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class WorkflowScreen extends StatefulWidget {
  final Map claim;
  const WorkflowScreen({super.key, required this.claim});

  @override
  State<WorkflowScreen> createState() => _WorkflowScreenState();
}

class _WorkflowScreenState extends State<WorkflowScreen> {
  late String status;

  @override
  void initState() {
    super.initState();
    status = widget.claim['status'] ?? "Pending";
  }

  Future<void> update(String s) async {
    await SupabaseService.updateStatus(widget.claim['id'], s);
    setState(() => status = s);
    Navigator.pop(context, true); // refresh dashboard
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F8),
      appBar: AppBar(
        title: const Text("Claim Workflow"),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // CLAIM CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.claim['patient_name'] ?? "",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("₹${widget.claim['total_amount']}",
                            style: const TextStyle(color: Colors.grey)),
                      ]),
                  Chip(
                    label: Text(status),
                    backgroundColor: statusColor(status).withOpacity(.15),
                    labelStyle: TextStyle(color: statusColor(status)),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            step("Pending"),
            step("Approved"),
            step("Rejected"),

            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () => update("Approved"),
                    child: const Text("Approve"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () => update("Rejected"),
                    child: const Text("Reject"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                    onPressed: () => update("Pending"),
                    child: const Text("Pending"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget step(String s) {
    final active = status == s;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: active ? statusColor(s) : Colors.grey.shade300,
        child: Icon(
          active ? Icons.check : Icons.circle,
          color: Colors.white,
        ),
      ),
      title: Text(s,
          style: TextStyle(
              fontWeight: active ? FontWeight.bold : FontWeight.normal)),
    );
  }

  Color statusColor(String s) {
    switch (s) {
      case "Approved":
        return Colors.green;
      case "Rejected":
        return Colors.red;
      default:
        return Colors.orange;
    }
  }
}
