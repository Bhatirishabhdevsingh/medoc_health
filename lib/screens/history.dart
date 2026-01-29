import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: SupabaseService.getClaims(),
      builder: (c, s) {
        if (!s.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final claims = s.data as List;

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: claims.length,
          itemBuilder: (_, i) {
            final c = claims[i];
            return Card(
              child: ListTile(
                title: Text(c['patient_name'] ?? ""),
                subtitle: Text("₹${c['total_amount']}"),
                trailing: Text(c['status'] ?? ""),
              ),
            );
          },
        );
      },
    );
  }
}
