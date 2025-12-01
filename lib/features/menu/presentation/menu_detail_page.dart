import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/models/menu_item.dart';
import '../../menu/application/menu_controller.dart';
import '../../cart/application/cart_controller.dart';

class MenuDetailPage extends ConsumerWidget {
  final String menuId;

  const MenuDetailPage({super.key, required this.menuId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuControllerProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    int quantity = 1;

    MenuItem? findItem(List<MenuItem> items) {
      try {
        return items.firstWhere((e) => e.id == menuId);
      } catch (_) {
        return null;
      }
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            context.pop();  
          },
        ),
        title: const Text('Detail'),
        actions: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 16),
        ],
      ),
      body: menuState.when(
        data: (items) {
          final item = findItem(items);
          if (item == null) {
            return const Center(child: Text('Menu tidak ditemukan'));
          }
          return StatefulBuilder(
            builder: (context, setState) {
              final totalPrice = item.price * quantity;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar
                    Container(
                      height: 220,
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.l),

                    // Nama paket
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Isi Menu:',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '• Nasi hangat pulen\n'
                      '• Ayam goreng bagian sayap\n'
                      '• Air mineral dingin (600 ml)',
                      style: TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: AppSpacing.m),
                    const Text(
                      'Deskripsi Singkat',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: AppSpacing.l),

                    // Harga dan qty
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Qty
                        Row(
                          children: [
                            _CircleIconButton(
                              icon: Icons.remove,
                              onTap: () {
                                if (quantity > 1) {
                                  setState(() => quantity--);
                                }
                              },
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                '$quantity',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            _CircleIconButton(
                              icon: Icons.add,
                              onTap: () => setState(() => quantity++),
                            ),
                          ],
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Harga Total',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textGrey,
                              ),
                            ),
                            Text(
                              'Rp ${totalPrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryRed,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.l),

                    PrimaryButton(
                      label: 'Tambahkan ke Keranjang',
                      onPressed: () async {
                        await cartController.addItem(item, quantity);
                        // TODO: panggil API create/Update cart di backend
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Ditambahkan ke keranjang'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Gagal memuat detail: $e')),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 22,
      child: Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.cardGrey,
        ),
        child: Icon(
          icon,
          size: 18,
        ),
      ),
    );
  }
}
