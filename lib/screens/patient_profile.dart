import 'package:flutter/material.dart';
import '../core/supabase_service.dart';

class PatientProfileScreen extends StatelessWidget {
  final Map patient;

  const PatientProfileScreen({super.key, required this.patient});

  Future<List> _bills() {
    return SupabaseService.client
        .from('bills')
        .select()
        .eq('patient_id', patient['patient_id']);
  }

  Future<List> _claims() {
    return SupabaseService.client
        .from('claims')
        .select()
        .eq('patient_id', patient['patient_id']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(patient['patient_name']),
      ),
      body: FutureBuilder(
        future: Future.wait([_bills(), _claims()]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final bills = snapshot.data![0];
          final claims = snapshot.data![1];

          final approved =
              claims.where((c) => c['status'] == 'Approved').length;
          final pending = claims.where((c) => c['status'] == 'Pending').length;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _header(),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat("Bills", bills.length),
                  _stat("Approved", approved),
                  _stat("Pending", pending),
                ],
              ),
              const SizedBox(height: 20),
              const Text("All Bills",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              ...bills.map((b) => Card(
                    child: ListTile(
                      title: Text(b['title'] ?? ''),
                      subtitle:
                          Text("₹${b['final_amount']} • ${b['created_at']}"),
                    ),
                  )),
            ],
          );
        },
      ),
    );
  }

  Widget _header() {
    return Column(
      children: [
        const CircleAvatar(
          radius: 40,
          child: Icon(Icons.person, size: 40),
        ),
        const SizedBox(height: 8),
        Text(
          patient['patient_name'],
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text("Insurance: ${patient['insurance_id'] ?? ''}",
            style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _stat(String title, int value) {
    return Column(
      children: [
        Text(value.toString(),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
