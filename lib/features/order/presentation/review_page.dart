import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  bool positive = true;

  @override
  Widget build(BuildContext context) {
    // TODO: ambil data rating dari backend
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: const Text('Tinjauan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _SegmentButton(
                    label: 'Positive',
                    selected: positive,
                    onTap: () => setState(() => positive = true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SegmentButton(
                    label: 'Negative',
                    selected: !positive,
                    onTap: () => setState(() => positive = false),
                    isGrey: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            const Text(
              '4.8',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => const Icon(Icons.star, color: Colors.amber),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Based on 58 reviews',
              style: TextStyle(fontSize: 12, color: AppColors.textGrey),
            ),
            const SizedBox(height: AppSpacing.l),
            Expanded(
              child: Column(
                children: const [
                  _RatingBar(label: 'Excellent', value: 0.8),
                  _RatingBar(label: 'Good', value: 0.6),
                  _RatingBar(label: 'Average', value: 0.4),
                  _RatingBar(label: 'Below Average', value: 0.2),
                  _RatingBar(label: 'Poor', value: 0.1),
                ],
              ),
            ),
            PrimaryButton(
              label: 'Confirm delivery',
              onPressed: () => context.go('/review-thankyou'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isGrey;

  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
    this.isGrey = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? (isGrey ? AppColors.cardGrey : AppColors.primaryRed)
        : Colors.white;
    final color =
        selected ? Colors.white : AppColors.textGrey;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _RatingBar extends StatelessWidget {
  final String label;
  final double value;

  const _RatingBar({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: value,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
