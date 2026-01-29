import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static late SupabaseClient client;

  static Future<void> init() async {
    const supabaseUrl = "https://seelgqrajxvjonzmoqgk.supabase.co";

    // 👇 Supabase dashboard → Settings → API → anon public key
    const supabaseAnonKey = "sb_publishable_cuX2zgqERBWgGh7W0HpvyQ_vVebWZ08";

    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );

    client = Supabase.instance.client;
  }

  static Future<List> getClaims() async {
    return await client.from('claims').select().order('created_at');
  }

  static Future insertClaim(Map<String, dynamic> data) async {
    await client.from('claims').insert(data);
  }

  static Future updateClaim(String id, Map<String, dynamic> data) async {
    await client.from('claims').update(data).eq('id', id);
  }

  static Future<void> updateStatus(String id, String status) async {
    await client.from('claims').update({"status": status}).eq("id", id);
  }

  // Get or create patient by insurance id
  static Future<Map> getOrCreatePatient(
      String name, String insuranceId, String contact) async {
    final res = await client
        .from('patients')
        .select()
        .eq('insurance_id', insuranceId)
        .maybeSingle();

    if (res != null) return res;

    final insert = await client
        .from('patients')
        .insert({
          "full_name": name,
          "insurance_id": insuranceId,
          "contact": contact,
        })
        .select()
        .single();

    return insert;
  }

// Create claim linked to patient
  static Future<Map> createClaim({
    required String patientName,
    required String insuranceId,
    required String contact,
  }) async {
    final patient = await getOrCreatePatient(patientName, insuranceId, contact);

    final claim = await client
        .from('claims')
        .insert({
          "patient_id": patient['id'],
          "status": "Submitted",
          "total_amount": 0,
        })
        .select()
        .single();

    return claim;
  }

// Add bill and auto update claim total
  static Future addBill(Map claim, Map bill) async {
    await client.from('bills').insert({
      ...bill,
      "patient_id": claim['patient_id'],
      "claim_id": claim['id'],
    });

    final sum = await client
        .from('bills')
        .select('final_amount')
        .eq('claim_id', claim['id']);

    double total = 0;
    for (var b in sum) {
      total += (b['final_amount'] ?? 0);
    }

    await client
        .from('claims')
        .update({"total_amount": total}).eq("id", claim['id']);
  }
}
