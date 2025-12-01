 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/menu_item.dart';
import '../../../shared/repositories/menu_repository.dart';

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return FakeMenuRepository();
});

final menuControllerProvider =
    FutureProvider<List<MenuItem>>((ref) async {
  final repo = ref.watch(menuRepositoryProvider);
  return repo.getMenuList();
});
