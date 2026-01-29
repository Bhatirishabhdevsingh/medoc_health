import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class ReportsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: SupabaseService.getClaims(),
      builder: (c, s) {
        if (!s.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final claims = s.data as List;

        double total =
            claims.fold(0.0, (sum, c) => sum + (c['total_amount'] ?? 0));

        int approved = claims.where((c) => c['status'] == "Approved").length;
        int pending = claims.where((c) => c['status'] == "Pending").length;
        int rejected = claims.where((c) => c['status'] == "Rejected").length;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text("Reports",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            stat("Total Revenue", "₹${total.toStringAsFixed(0)}"),
            stat("Approved Claims", approved.toString()),
            stat("Pending Claims", pending.toString()),
            stat("Rejected Claims", rejected.toString()),
          ],
        );
      },
    );
  }

  Widget stat(String t, String v) => Card(
        child: ListTile(
          title: Text(t),
          trailing: Text(v,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      );
}
