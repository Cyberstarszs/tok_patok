import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/order.dart';
import '../../../shared/repositories/order_repository.dart';

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return FakeOrderRepository(); // dummy
});

final orderControllerProvider =
    StateNotifierProvider<OrderController, AsyncValue<List<Order>>>((ref) {
  final repo = ref.watch(orderRepositoryProvider);
  return OrderController(repo)..loadHistory();
});

class OrderController extends StateNotifier<AsyncValue<List<Order>>> {
  final OrderRepository _repository;

  OrderController(this._repository) : super(const AsyncValue.loading());

  Future<void> loadHistory() async {
    try {
      final list = await _repository.getOrders();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// Dummy Order model
class Order {
  final String id;
  final String status;

  Order({
    required this.id,
    required this.status,
  });
}

// Dummy repository interface
abstract class OrderRepository {
  Future<List<Order>> getOrders();
}

// Dummy fake implementation
class FakeOrderRepository implements OrderRepository {
  @override
  Future<List<Order>> getOrders() async {
    return [];
  }
}
