import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class CongratsPage extends StatelessWidget {
  const CongratsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppColors.primaryRed,
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Center(
                child: Icon(
                  Icons.card_giftcard,
                  color: Colors.white,
                  size: 60,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            const Text(
              'Selamat!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Akun Anda telah berhasil dibuat.\nSilakan nikmati menu terbaik kami.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Memulai',
              onPressed: () => context.go('/home'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
