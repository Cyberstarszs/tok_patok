class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final bool isBestSeller;
  final String? image; // nullable agar bebas error

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.isBestSeller = false,
    this.image, // opsional
  });
}

class MenuItemSimple {
  final String id;
  final String name;
  final int price;

  const MenuItemSimple({
    required this.id,
    required this.name,
    required this.price,
  });
}
