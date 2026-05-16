import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';
import 'cart_screen.dart';

class KonafaMenuScreen extends StatelessWidget {
  const KonafaMenuScreen({super.key});

  static const List<Map<String, dynamic>> menuItems = [
    {'name': 'Konafa Khashna', 'desc': 'Rough konafa with cheese', 'price': 2.500, 'category': '🍯 Konafa'},
    {'name': 'Konafa Khashna Red', 'desc': 'Konafa Khashna with cheese', 'price': 2.500, 'category': '🍯 Konafa'},
    {'name': 'Kunafa With Cream', 'desc': 'Cold kunafa with cream', 'price': 2.500, 'category': '🍯 Konafa'},
    {'name': 'Konafa with Nuts', 'desc': 'Your choice of size', 'price': 2.500, 'category': '🍯 Konafa'},
    {'name': 'Basbousa with Cream', 'desc': 'Top rated basbousa', 'price': 2.500, 'category': '🍯 Konafa'},
    {'name': 'Umm Ali dish', 'desc': 'Traditional Umm Ali', 'price': 1.500, 'category': '🍯 Konafa'},
    {'name': 'Greek milk cake', 'desc': 'Milk cake', 'price': 1.000, 'category': '🆕 Our New'},
    {'name': 'Ice cream balls', 'desc': 'Luxurious ice cream scoops in six different flavors', 'price': 6.000, 'category': '🍦 Ice Cream'},
    {'name': 'Ice cream sticks', 'desc': 'Delicious ice cream sticks in eight different flavors', 'price': 7.000, 'category': '🍦 Ice Cream'},
    {'name': 'Ice Cream Cups', 'desc': 'Delicious ice cream glasses combining 8 different flavors', 'price': 9.000, 'category': '🍦 Ice Cream'},
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final categories = menuItems.map((e) => e['category'] as String).toSet().toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: const Color(0xFF4e342e),
            expandedHeight: 120,
            pinned: true,
            actions: [
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const CartScreen())),
                  ),
                  if (cart.totalItems > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                            color: Colors.white, shape: BoxShape.circle),
                        child: Text(
                          '${cart.totalItems}',
                          style: const TextStyle(
                              color: Color(0xFF4e342e),
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Konafa Habiba',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              background: Container(color: const Color(0xFF4e342e)),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              for (final category in categories) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Text(category,
                      style: const TextStyle(
                          color: Color(0xFF4e342e),
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ),
                for (final item in menuItems.where((e) => e['category'] == category))
                  _buildItem(context, cart, item),
              ],
              const SizedBox(height: 30),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, CartProvider cart, Map<String, dynamic> item) {
    final quantity = cart.items
        .where((i) => i.name == item['name'])
        .fold(0, (sum, i) => sum + i.quantity);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha((0.08 * 255).round()), blurRadius: 8)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'],
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(item['desc'],
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                Text('KWD ${(item['price'] as double).toStringAsFixed(3)}',
                    style: const TextStyle(
                        color: Color(0xFF4e342e), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          quantity == 0
              ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4e342e),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => cart.addItem(item['name'], item['price']),
                  child: const Text('Add', style: TextStyle(color: Colors.white)),
                )
              : Row(
                  children: [
                    GestureDetector(
                      onTap: () => cart.removeItem(item['name']),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                            color: Color(0xFF4e342e), shape: BoxShape.circle),
                        child: const Icon(Icons.remove, color: Colors.white, size: 16),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '$quantity',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => cart.addItem(item['name'], item['price']),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                            color: Color(0xFF4e342e), shape: BoxShape.circle),
                        child: const Icon(Icons.add, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
