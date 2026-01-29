import 'package:flutter/material.dart';
import '../core/supabase_service.dart';
import 'new_claim.dart';
import 'workflow.dart';
import 'reports.dart';
import 'history.dart';
import 'profile.dart';
import 'patient_profile.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List claims = [];
  List filtered = [];
  bool loading = true;
  int index = 0;
  final search = TextEditingController();

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() => loading = true);
    final data = await SupabaseService.getClaims();
    setState(() {
      claims = data;
      filtered = data;
      loading = false;
    });
  }

  double get totalManaged =>
      claims.fold(0.0, (s, c) => s + (c['total_amount'] ?? 0));

  double statusAmount(String status) => claims
      .where((c) => (c['status'] ?? '') == status)
      .fold(0.0, (s, c) => s + (c['total_amount'] ?? 0));

  int statusCount(String status) =>
      claims.where((c) => (c['status'] ?? '') == status).length;

  @override
  Widget build(BuildContext context) {
    final pages = [
      homeUI(),
      ReportsScreen(),
      HistoryScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F8),
      body: IndexedStack(index: index, children: pages),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF136DEC),
        onPressed: () async {
          final res = await Navigator.push(context,
              MaterialPageRoute(builder: (_) => const NewClaimScreen()));
          if (res == true) load();
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF136DEC),
        unselectedItemColor: Colors.grey,
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }

  // ================= HOME DASHBOARD =================

  Widget homeUI() {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _topBar(),
          const SizedBox(height: 16),
          _statsRow(),
          const SizedBox(height: 16),
          _searchBar(),
          const SizedBox(height: 20),
          _recentHeader(),
          const SizedBox(height: 10),
          ...filtered.map((c) => _claimTile(c)).toList(),
          const SizedBox(height: 20),
          const Center(
            child: Text("Developed by Rishabhadev Singh",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // ================= COMPONENTS =================

  Widget _topBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text("MEDOC HEALTH",
              style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 2,
                  color: Color(0xFF136DEC),
                  fontWeight: FontWeight.bold)),
          Text("Claims Dashboard",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ]),
        Row(children: const [
          Icon(Icons.notifications_none, color: Colors.grey),
          SizedBox(width: 12),
          Icon(Icons.account_circle_outlined, color: Colors.grey),
        ])
      ],
    );
  }

  Widget _statsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: [
        _statCard("Total Managed", "₹${totalManaged.toStringAsFixed(0)}",
            "Live from DB", const Color(0xFF136DEC), true),
        _statCard("Active", "₹${statusAmount("Approved").toStringAsFixed(0)}",
            "${statusCount("Approved")} Active Claims", Colors.white, false),
        _statCard("Pending", "₹${statusAmount("Pending").toStringAsFixed(0)}",
            "${statusCount("Pending")} Pending", Colors.white, false),
      ]),
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: search,
              decoration: const InputDecoration(
                hintText: "Search by patient, status, amount",
                border: InputBorder.none,
                isDense: true,
              ),
              onChanged: (v) {
                setState(() {
                  final q = v.toLowerCase();
                  filtered = claims.where((c) {
                    return (c['patient_name'] ?? "")
                            .toLowerCase()
                            .contains(q) ||
                        (c['status'] ?? "").toLowerCase().contains(q) ||
                        (c['total_amount'] ?? "").toString().contains(q);
                  }).toList();
                });
              },
            ),
          ),
          if (search.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: () {
                search.clear();
                setState(() => filtered = claims);
              },
            ),
        ],
      ),
    );
  }

  Widget _recentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text("Recent Claims",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text("View All",
            style: TextStyle(
                color: Color(0xFF136DEC), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _statCard(
      String title, String value, String sub, Color color, bool main) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: main ? color : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: main ? color.withOpacity(.3) : Colors.black12,
              blurRadius: 12)
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: TextStyle(
                color: main ? Colors.white70 : Colors.grey,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(value,
            style: TextStyle(
                color: main ? Colors.white : Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(sub,
            style: TextStyle(
                color: main ? Colors.white70 : Colors.grey, fontSize: 12)),
      ]),
    );
  }

  Widget _claimTile(Map c) {
    final Color sColor = statusColor(c['status']);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

        leading: CircleAvatar(
          backgroundColor: sColor.withValues(alpha: 0.15),
          child: Icon(Icons.receipt_long, size: 20, color: sColor),
        ),

        title: Text(
          c['patient_name'] ?? "",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        subtitle: Text(
          "₹${c['total_amount'] ?? 0}",
          style: const TextStyle(fontSize: 12),
        ),

        trailing: Chip(
          label: Text(
            c['status'] ?? "",
            style: const TextStyle(fontSize: 11),
          ),
          backgroundColor: sColor.withValues(alpha: 0.15),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),

        // 👉 Normal tap = workflow
        onTap: () async {
          final res = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => WorkflowScreen(claim: c)),
          );
          if (res == true && mounted) load();
        },

        // 👉 Long press = patient profile
        onLongPress: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PatientProfileScreen(
                patient: {
                  "patient_id": c['patient_id'],
                  "patient_name": c['patient_name'],
                  "insurance_id": c['policy_holder'],
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Color statusColor(String? s) {
    switch (s) {
      case "Approved":
        return Colors.green;
      case "Submitted":
        return const Color(0xFF136DEC);
      case "Partially Settled":
        return Colors.orange;
      case "Rejected":
        return Colors.red;
      case "Draft":
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
}
