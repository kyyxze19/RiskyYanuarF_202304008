class Product {
  final String id;
  final String name;
  final double price;
  final String iconAsset;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.iconAsset,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}
