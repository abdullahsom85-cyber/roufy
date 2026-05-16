import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';
import 'cart_screen.dart';

class AdamMenuScreen extends StatelessWidget {
  const AdamMenuScreen({super.key});

  static const List<Map<String, dynamic>> menuItems = [
    {'name': 'Small Hummus', 'desc': 'Crushed chickpeas seasoned with tahini and spices', 'price': 1.000, 'category': '🥗 Picks for you'},
    {'name': 'Tabula', 'desc': 'Parsley, groats, tomatoes, lemon, onion, and olive oil', 'price': 1.250, 'category': '🥗 Picks for you'},
    {'name': 'Meat Arayes', 'desc': 'Fresh bread stuffed with seasoned minced meat', 'price': 2.000, 'category': '🥗 Picks for you'},
    {'name': 'Grilled Chicken', 'desc': 'Charcoal-grilled chicken with special marinade', 'price': 3.000, 'category': '🥗 Picks for you'},
    {'name': 'mashawi 3 persons', 'desc': '3 meat kebab, 2 tikka, 2 shish tawook, 4 pieces meat arayes', 'price': 7.950, 'category': '👨‍👩‍👧 Family meals'},
    {'name': 'Grilled Dish Large', 'desc': '5 kebab, 3 shish taouk, 2 Lamb Chops, 2 arays, whole chicken', 'price': 13.000, 'category': '👨‍👩‍👧 Family meals'},
    {'name': 'mashawi 6 person', 'desc': '4 meat kebab, whole chicken, 2 tikka, 2 shish tawook, 2 arayes', 'price': 15.750, 'category': '👨‍👩‍👧 Family meals'},
    {'name': 'Grills Meal', 'desc': 'Grills Meal', 'price': 4.250, 'category': '🍽️ Value Meals'},
    {'name': 'Sofra Tawook', 'desc': 'Chicken pieces marinated with lemon, vinegar and spices', 'price': 5.500, 'category': '🔥 Grills'},
    {'name': 'Adana Kebab Spicy', 'desc': 'Turkish kebab with grilled pepper on charcoal', 'price': 3.250, 'category': '🔥 Grills'},
    {'name': 'Kebab Halabi', 'desc': '3 delicious Halabi kebab skewers served with potatoes', 'price': 3.100, 'category': '🔥 Grills'},
    {'name': 'Orfa Kebab', 'desc': 'Charcoal grilled meat with fresh eggplant pieces', 'price': 3.250, 'category': '🔥 Grills'},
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
            backgroundColor: const Color(0xFFb71c1c),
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
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${cart.totalItems}',
                          style: const TextStyle(
                              color: Color(0xFFb71c1c),
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Adam Chef',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              background: Container(color: const Color(0xFFb71c1c)),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              for (final category in categories) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Text(category,
                      style: const TextStyle(
                          color: Color(0xFFb71c1c),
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
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)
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
                        color: Color(0xFFb71c1c), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          quantity == 0
              ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFb71c1c),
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
                            color: Color(0xFFb71c1c), shape: BoxShape.circle),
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
                            color: Color(0xFFb71c1c), shape: BoxShape.circle),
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
