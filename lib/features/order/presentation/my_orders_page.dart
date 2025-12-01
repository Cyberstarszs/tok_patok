import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: load dari OrderRepository.getOrderHistory
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Pesanan Saya'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          children: [
            const SizedBox(height: 80),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.check_circle,
                  color: Colors.white,
                  size: 70,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            const Text(
              'Pesanan berhasil diselesaikan!\nTerima kasih',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Pesanan saya',
              onPressed: () => context.go('/order-status'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
