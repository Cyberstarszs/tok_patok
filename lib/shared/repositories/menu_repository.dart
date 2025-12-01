 
import '../models/menu_item.dart';

abstract class MenuRepository {
  Future<List<MenuItem>> getMenuList();
}

class FakeMenuRepository implements MenuRepository {
  @override
  Future<List<MenuItem>> getMenuList() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const [
      MenuItem(
        id: '1',
        name: 'PAKET 1 Tok Patok',
        description: 'Nasi + Ayam Geprek + Air Botol',
        price: 10000,
        isBestSeller: true,
      ),
      MenuItem(
        id: '2',
        name: 'PAKET 2 Tok Patok',
        description: 'Nasi + Ayam + Sayap',
        price: 12000,
        isBestSeller: true,
      ),
      MenuItem(
        id: '3',
        name: 'PAKET 3 Tok Patok',
        description: 'Paket hemat untukmu',
        price: 14000,
      ),
      MenuItem(
        id: '4',
        name: 'PAKET 4 Tok Patok',
        description: 'Paket komplit keluarga',
        price: 15000,
      ),
    ];
  }
}
