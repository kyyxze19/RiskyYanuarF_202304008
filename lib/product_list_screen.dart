import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models.dart';
import 'cart_provider.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatelessWidget {
  final List<Product> _products = [
    Product(id: 'p1', name: 'Minimalist Chair', price: 45.0, iconAsset: 'chair'),
    Product(id: 'p2', name: 'Desk Lamp', price: 25.0, iconAsset: 'light'),
    Product(id: 'p3', name: 'Coffee Table', price: 80.0, iconAsset: 'table_bar'),
    Product(id: 'p4', name: 'Plant Pot', price: 15.0, iconAsset: 'local_florist'),
    Product(id: 'p5', name: 'Wall Clock', price: 30.0, iconAsset: 'schedule'),
  ];

  ProductListScreen({super.key});

  IconData _getIcon(String asset) {
    switch (asset) {
      case 'chair': return Icons.chair;
      case 'light': return Icons.light;
      case 'table_bar': return Icons.table_bar;
      case 'local_florist': return Icons.local_florist;
      case 'schedule': return Icons.schedule;
      default: return Icons.widgets;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartItemCount = context.watch<CartProvider>().itemCount;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Mini E-Commerce'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$cartItemCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getIcon(product.iconAsset),
                  color: Colors.blue[800],
                  size: 32,
                ),
              ),
              title: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                ),
              ),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  context.read<CartProvider>().addToCart(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} ditambahkan ke keranjang!'),
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.blue[800],
                    ),
                  );
                },
                child: const Text('Add to Cart'),
              ),
            ),
          );
        },
      ),
    );
  }
}
