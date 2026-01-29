import 'package:flutter/material.dart';
import 'dashboard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final user = TextEditingController();
  final pass = TextEditingController();
  bool show = false;
  String error = "";

  void login() {
    if (user.text == "admin" && pass.text == "1234") {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const DashboardScreen()));
    } else {
      setState(() => error = "Invalid Admin Credentials");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F5),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text("MEDOC HEALTH",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2)),
            const SizedBox(height: 40),
            CircleAvatar(
              radius: 36,
              backgroundColor: const Color(0xFFFFF3D6),
              child:
                  Icon(Icons.security, size: 40, color: Colors.orange.shade600),
            ),
            const SizedBox(height: 16),
            const Text("Admin Login",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text("Secure access for insurance claim management",
                textAlign: TextAlign.center),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 20)
                ],
              ),
              child: Column(
                children: [
                  field("Admin ID", user, Icons.person),
                  const SizedBox(height: 14),
                  field("Password", pass, Icons.lock, hide: !show),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                        onPressed: () => setState(() => show = !show),
                        icon: Icon(
                            show ? Icons.visibility_off : Icons.visibility)),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: const Color(0xFFFFF3D6),
                        borderRadius: BorderRadius.circular(10)),
                    child: const Row(
                      children: [
                        Icon(Icons.info, color: Colors.orange),
                        SizedBox(width: 8),
                        Text("Demo ID: admin | Pass: 1234")
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF4C32F),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: login,
                      icon: const Icon(Icons.login),
                      label: const Text("Secure Login",
                          style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  if (error.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(error,
                          style: const TextStyle(color: Colors.red)),
                    ),
                ],
              ),
            ),
            const Spacer(),
            const Text("Forgot your password?",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            const Text("DEVELOPED BY RISHABHADEV SINGH",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget field(String label, TextEditingController c, IconData i,
      {bool hide = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: c,
          obscureText: hide,
          decoration: InputDecoration(
            prefixIcon: Icon(i),
            hintText: "Enter your ${label.toLowerCase()}",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}
