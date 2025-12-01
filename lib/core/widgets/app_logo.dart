// File: lib/core/widgets/app_logo.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 140});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.yellow[600],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              'assets/images/logo.png', // Path gambar logo
              width: size * 0.6,  // Ukuran gambar 60% dari ukuran lingkaran
              height: size * 0.6,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'PATOK',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'AYAM CRISPY GEBOY',
          style: TextStyle(
            fontSize: 11,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
