import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _paymentIndex = 3; // COD default

  @override
  Widget build(BuildContext context) {
    // TODO: ambil total dari CartController / Order
    const double total = 500000;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: const Text('Check-out'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Wahyu Hidayatullah',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'BDT ${total.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryRed,
              ),
            ),
            const SizedBox(height: AppSpacing.m),

            // Alamat
            InkWell(
              onTap: () {
                // TODO: navigasi ke screen alamat
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.location_on_outlined),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Alamat\nJl. Larangan Badung Palengan',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),

            _PaymentTile(
              label: 'Credit Card',
              icon: Icons.credit_card,
              selected: _paymentIndex == 0,
              onTap: () => setState(() => _paymentIndex = 0),
            ),
            const SizedBox(height: AppSpacing.s),
            _PaymentTile(
              label: 'Gopay',
              icon: Icons.account_balance_wallet_outlined,
              selected: _paymentIndex == 1,
              onTap: () => setState(() => _paymentIndex = 1),
            ),
            const SizedBox(height: AppSpacing.s),
            _PaymentTile(
              label: 'Briva',
              icon: Icons.account_balance_outlined,
              selected: _paymentIndex == 2,
              onTap: () => setState(() => _paymentIndex = 2),
            ),
            const SizedBox(height: AppSpacing.s),
            _PaymentTile(
              label: 'COD',
              icon: Icons.money,
              selected: _paymentIndex == 3,
              onTap: () => setState(() => _paymentIndex = 3),
              dotColor: Colors.red,
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Pesan Sekarang',
              onPressed: () {
                // TODO: panggil OrderRepository.createOrder
                context.go('/orders');
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final Color? dotColor;

  const _PaymentTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.dotColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primaryRed : Colors.grey.shade400;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.m),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            Icon(icon, size: 26),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
              child: Center(
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? (dotColor ?? color) : Colors.transparent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
