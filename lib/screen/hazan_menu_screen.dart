import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';
import 'cart_screen.dart';

class HazanMenuScreen extends StatelessWidget {
  final bool isArabic;
  const HazanMenuScreen({super.key, this.isArabic = false});

  static const List<Map<String, dynamic>> menuItems = [
    // Hot Milk Base Coffee
    {'name': 'Hot Latte', 'desc': 'Regular latte Coffee with milk', 'price': 1.500, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Cappucino', 'desc': 'Regular cappucino Coffee with milk', 'price': 1.500, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Flat White', 'desc': 'Regular flat white Coffee with milk', 'price': 1.500, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Spanish Latte', 'desc': 'Sweet coffee with milk and spanish sauce', 'price': 2.000, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Caramel Latte', 'desc': 'Sweet coffee with milk and caramel sauce', 'price': 2.000, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Latte', 'desc': 'Regular latte Coffee with milk', 'price': 1.500, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Spanish Latte', 'desc': 'Sweet coffee with milk and spanish sauce', 'price': 2.000, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Caramel Latte', 'desc': 'Sweet coffee with milk and caramel sauce', 'price': 2.000, 'category': '☕ Hot Milk Base Coffee', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    // Black Coffee
    {'name': 'Hot Americano', 'desc': 'Black coffee with espresso', 'price': 1.500, 'category': '🖤 Black Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Filter Coffee', 'desc': 'Black filter coffee', 'price': 2.000, 'category': '🖤 Black Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Americano', 'desc': 'Black coffee with espresso', 'price': 1.500, 'category': '🖤 Black Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Filter Coffee', 'desc': 'Black filter coffee', 'price': 2.000, 'category': '🖤 Black Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Shaken Espresso', 'desc': 'Espresso with ice', 'price': 1.250, 'category': '🖤 Black Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    // Non Coffee
    {'name': 'Iced Tea Cherry Banana', 'desc': 'Ice tea with flavor of cherry and banana', 'price': 2.000, 'category': '🍵 Non Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hot Matcha', 'desc': 'Latte with Matcha', 'price': 2.000, 'category': '🍵 Non Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Iced Matcha', 'desc': 'Latte with Matcha', 'price': 2.000, 'category': '🍵 Non Coffee Drinks', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    // Dessert
    {'name': 'Black Sesame Danish', 'desc': 'Black sesame chocolate danish', 'price': 1.250, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Hazelnut Cruffin', 'desc': 'Hazelnut chocolate cruffin', 'price': 1.250, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Brownie', 'desc': 'Chocolate caramel brownie', 'price': 1.000, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Cookies Brownie', 'desc': 'Dessert bite of cookie and brownie', 'price': 0.750, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Blueberry English Cake', 'desc': 'English cake with flavor of blueberry', 'price': 1.250, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    {'name': 'Double Chocolate Cookie', 'desc': 'Fresh double chocolate cookies', 'price': 0.500, 'category': '🍰 Dessert', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638640958384515242'},
    // Coffee Beans
    {'name': 'Brazil Coffee Beans', 'desc': 'Roasted Brazilian beans', 'price': 3.500, 'category': '🫘 Roasted Coffee Beans', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638762792230396339'},
    {'name': 'Colombian Coffee Beans', 'desc': 'Roasted coffee beans', 'price': 5.000, 'category': '🫘 Roasted Coffee Beans', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638762792230396339'},
    {'name': 'Ethiopia Coffee Beans', 'desc': 'Roasted coffee beans', 'price': 5.000, 'category': '🫘 Roasted Coffee Beans', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638748659991971731'},
    // Combo
    {'name': 'Americano + Brownie', 'desc': 'Combo deal', 'price': 2.500, 'category': '🎁 Combo Offers', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638755593230901757'},
    {'name': 'Spanish Latte + Brownie', 'desc': 'Combo deal', 'price': 3.000, 'category': '🎁 Combo Offers', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638755593230901757'},
    {'name': 'Hazan Coffee Box', 'desc': 'Coffee box with cup, straw and beans', 'price': 11.000, 'category': '🎁 Combo Offers', 'image': 'https://images.deliveryhero.io/image/talabat/MenuItems/mmw_638755593230901757'},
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
            backgroundColor: const Color(0xFFf55905),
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
                              color: Color(0xFFf55905),
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Hazan Menu',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              background: Container(color: const Color(0xFFf55905)),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              for (final category in categories) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Text(
                    category,
                    style: const TextStyle(
                      color: Color(0xFFf55905),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            child: Image.network(
              item['image'],
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 100,
                height: 100,
                color: Colors.grey[200],
                child: const Icon(Icons.coffee, color: Color(0xFFf55905), size: 40),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name'],
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(item['desc'],
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'KWD ${(item['price'] as double).toStringAsFixed(3)}',
                        style: const TextStyle(
                            color: Color(0xFFf55905),
                            fontWeight: FontWeight.bold),
                      ),
                      quantity == 0
                          ? ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFf55905),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                minimumSize: const Size(60, 32),
                              ),
                              onPressed: () => cart.addItem(item['name'], item['price']),
                              child: const Text('Add',
                                  style: TextStyle(color: Colors.white, fontSize: 13)),
                            )
                          : Row(
                              children: [
                                GestureDetector(
                                  onTap: () => cart.removeItem(item['name']),
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFf55905),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.remove, color: Colors.white, size: 16),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Text('$quantity',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold, fontSize: 16)),
                                ),
                                GestureDetector(
                                  onTap: () => cart.addItem(item['name'], item['price']),
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFf55905),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.add, color: Colors.white, size: 16),
                                  ),
                                ),
                              ],
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
