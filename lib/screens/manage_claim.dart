import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class ManageClaim extends StatelessWidget {
  const ManageClaim({super.key});

  @override
  Widget build(BuildContext context) {
    final claim = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(title: Text("Claim ${claim['claim_code'] ?? ''}")),
      body: Column(
        children: [
          ListTile(
              title: const Text("Patient"),
              subtitle: Text(claim['patient_name'])),
          ListTile(
              title: const Text("Status"), subtitle: Text(claim['status'])),
          ElevatedButton(
            child: const Text("Approve"),
            onPressed: () {
              SupabaseService.updateClaim(claim['id'], {'status': 'Approved'});
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}
