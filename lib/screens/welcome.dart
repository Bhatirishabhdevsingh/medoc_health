import 'package:flutter/material.dart';
import 'login.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // PREMIUM CARE
            const Text(
              "•  PREMIUM CARE  •",
              style: TextStyle(
                letterSpacing: 2,
                color: Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 40),

            // SHIELD LOGO
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  height: 160,
                  width: 160,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF2F5FF),
                  ),
                ),
                const Icon(Icons.shield, size: 120, color: Color(0xFF1F3C88)),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // TITLE
            const Text(
              "MEDOC\nHEALTH",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 36,
                height: 1.1,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1F2D5C),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Hassle-free Insurance Management",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 50),

            // GET STARTED BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1F2D5C), Color(0xFFFFA23F)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 15),
                  ],
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()));
                  },
                  child: const Center(
                    child: Text(
                      "Get Started  →",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ADMIN LOGIN
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()));
                },
                child: const Text("Admin Login"),
              ),
            ),

            const Spacer(),

            // FOOTER
            const Text(
              "DEVELOPED BY",
              style: TextStyle(letterSpacing: 2, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            const Text(
              "RISHABHADEV SINGH",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Color(0xFF1F2D5C)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
