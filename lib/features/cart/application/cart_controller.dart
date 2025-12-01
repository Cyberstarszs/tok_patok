 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/cart_item.dart';
import '../../../shared/models/menu_item.dart';

final cartControllerProvider =
    StateNotifierProvider<CartController, AsyncValue<List<CartItem>>>(
  (ref) => CartController(),
);

class CartController extends StateNotifier<AsyncValue<List<CartItem>>> {
  CartController() : super(const AsyncValue.data([]));

  Future<void> addItem(MenuItem item, int qty) async {
    final current = state.value ?? [];
    final index = current.indexWhere((e) => e.item.id == item.id);

    List<CartItem> updated;
    if (index == -1) {
      updated = [...current, CartItem(item: item, quantity: qty)];
    } else {
      final existing = current[index];
      updated = [...current];
      updated[index] = existing.copyWith(
        quantity: existing.quantity + qty,
      );
    }

    // TODO: ganti dengan API cart di Express
    state = AsyncValue.data(updated);
  }

  Future<void> removeItem(String menuId) async {
    final current = state.value ?? [];
    final idx = current.indexWhere((e) => e.item.id == menuId);
    if (idx == -1) return;

    final existing = current[idx];
    List<CartItem> updated = [...current];
    if (existing.quantity <= 1) {
      updated.removeAt(idx);
    } else {
      updated[idx] = existing.copyWith(
        quantity: existing.quantity - 1,
      );
    }

    // TODO: sync ke API backend
    state = AsyncValue.data(updated);
  }

  Future<void> clear() async {
    state = const AsyncValue.data([]);
  }
}
