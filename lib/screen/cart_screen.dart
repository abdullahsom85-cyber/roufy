import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE8DDD0)),
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                color: Color(0xFF3B2314), size: 16),
          ),
        ),
        title: const Text(
          'Your Order',
          style: TextStyle(
            color: Color(0xFF3B2314),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: cart.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8DDD0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.shopping_bag_outlined,
                        color: Color(0xFF8B6347), size: 36),
                  ),
                  const SizedBox(height: 16),
                  const Text('Your cart is empty',
                      style: TextStyle(
                          color: Color(0xFF3B2314),
                          fontWeight: FontWeight.bold,
                          fontSize: 18)),
                  const SizedBox(height: 6),
                  const Text('Add something from the menu!',
                      style: TextStyle(color: Color(0xFF9E8A7A), fontSize: 14)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final item = cart.items[i];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE8DDD0)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0E8DA),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.coffee_rounded,
                                  color: Color(0xFF8B6347), size: 22),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: Color(0xFF3B2314))),
                                  const SizedBox(height: 4),
                                  Text(
                                    'KWD ${item.price.toStringAsFixed(3)} each',
                                    style: const TextStyle(
                                        color: Color(0xFF9E8A7A), fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                _CircleBtn(
                                    icon: Icons.remove,
                                    onTap: () => cart.removeItem(item.name)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Text('${item.quantity}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Color(0xFF3B2314))),
                                ),
                                _CircleBtn(
                                    icon: Icons.add,
                                    onTap: () =>
                                        cart.addItem(item.name, item.price)),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'KWD ${(item.price * item.quantity).toStringAsFixed(3)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF3B2314)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // ── Summary ───────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 20,
                          offset: Offset(0, -4))
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal',
                              style: TextStyle(
                                  color: Color(0xFF9E8A7A), fontSize: 14)),
                          Text('KWD ${cart.total.toStringAsFixed(3)}',
                              style: const TextStyle(
                                  color: Color(0xFF3B2314),
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Points preview
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF8E8),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFF0D890)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.stars_rounded,
                                color: Color(0xFFD4A853), size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'You\'ll earn ${cart.pendingPoints} points!',
                              style: const TextStyle(
                                  color: Color(0xFF8B6347),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13),
                            ),
                          ],
                        ),
                      ),

                      const Divider(color: Color(0xFFE8DDD0)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total',
                              style: TextStyle(
                                  color: Color(0xFF3B2314),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                          Text(
                            'KWD ${cart.total.toStringAsFixed(3)}',
                            style: const TextStyle(
                                color: Color(0xFF3B2314),
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final points = cart.pendingPoints;
                            cart.placeOrder();
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Order placed! ☕  +$points pts earned'),
                                backgroundColor: const Color(0xFF3B2314),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3B2314),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          child: const Text('Place Order',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF0E8DA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF3B2314), size: 16),
      ),
    );
  }
}
