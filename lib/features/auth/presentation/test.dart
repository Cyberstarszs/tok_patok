import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // kalau kamu pakai

class CongratsPage extends StatelessWidget {
  const CongratsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 40),


            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.check,
                size: 60,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 24),
            Text(
              "Selamat!",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
