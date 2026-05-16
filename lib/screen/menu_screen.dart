import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';
import 'cart_screen.dart';

class MenuScreen extends StatefulWidget {
  final bool isArabic;
  const MenuScreen({super.key, this.isArabic = false});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';

  static const List<Map<String, dynamic>> menuItems = [
    // Hot
    {
      'name': 'Espresso',
      'nameAr': 'إسبريسو',
      'desc': 'Single shot of our signature dark roast.',
      'descAr': 'جرعة واحدة من تحميصنا الداكن المميز.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.coffee,
    },
    {
      'name': 'Caffè Latte',
      'nameAr': 'كافيه لاتيه',
      'desc': 'Smooth espresso with steamed milk.',
      'descAr': 'إسبريسو ناعم مع حليب مبخر.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.local_cafe,
    },
    {
      'name': 'Cappuccino',
      'nameAr': 'كابتشينو',
      'desc': 'Espresso, steamed milk and a thick foam crown.',
      'descAr': 'إسبريسو وحليب مبخر مع طبقة رغوة كثيفة.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.emoji_food_beverage,
    },
    {
      'name': 'Flat White',
      'nameAr': 'فلات وايت',
      'desc': 'Velvety microfoam over a double ristretto.',
      'descAr': 'رغوة ناعمة على ريستريتو مزدوج.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.coffee_maker,
    },
    {
      'name': 'Hot Spanish Latte',
      'nameAr': 'لاتيه إسباني',
      'desc': 'Sweet coffee with milk and spanish sauce.',
      'descAr': 'قهوة حلوة بالحليب والصوص الإسباني.',
      'price': 2.000,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.local_cafe,
    },
    {
      'name': 'Hot Caramel Latte',
      'nameAr': 'لاتيه كراميل',
      'desc': 'Sweet coffee with milk and caramel sauce.',
      'descAr': 'قهوة حلوة بالحليب وصوص الكراميل.',
      'price': 2.000,
      'currency': 'KWD',
      'category': 'Hot',
      'icon': Icons.local_cafe,
    },
    // Cold
    {
      'name': 'Iced Latte',
      'nameAr': 'لاتيه مثلج',
      'desc': 'Cold milk poured over fresh espresso.',
      'descAr': 'حليب بارد فوق إسبريسو طازج.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Cold',
      'icon': Icons.ac_unit,
    },
    {
      'name': 'Iced Spanish Latte',
      'nameAr': 'لاتيه إسباني مثلج',
      'desc': 'Sweet coffee with milk and spanish sauce.',
      'descAr': 'قهوة حلوة بالحليب والصوص الإسباني مثلجة.',
      'price': 2.000,
      'currency': 'KWD',
      'category': 'Cold',
      'icon': Icons.ac_unit,
    },
    {
      'name': 'Iced Caramel Latte',
      'nameAr': 'لاتيه كراميل مثلج',
      'desc': 'Sweet coffee with milk and caramel sauce.',
      'descAr': 'قهوة حلوة بالحليب وصوص الكراميل مثلجة.',
      'price': 2.000,
      'currency': 'KWD',
      'category': 'Cold',
      'icon': Icons.ac_unit,
    },
    {
      'name': 'Cold Brew',
      'nameAr': 'كولد برو',
      'desc': 'Slow-steeped for 12 hours, smooth and bold.',
      'descAr': 'مُنقّع ببطء لـ 12 ساعة، ناعم وقوي.',
      'price': 2.000,
      'currency': 'KWD',
      'category': 'Cold',
      'icon': Icons.water_drop,
    },
    {
      'name': 'Iced Americano',
      'nameAr': 'أمريكانو مثلج',
      'desc': 'Espresso over ice with cold water.',
      'descAr': 'إسبريسو فوق الثلج مع ماء بارد.',
      'price': 1.500,
      'currency': 'KWD',
      'category': 'Cold',
      'icon': Icons.local_drink,
    },
    // Bakery
    {
      'name': 'Black Sesame Danish',
      'nameAr': 'دانش سمسم أسود',
      'desc': 'Black sesame chocolate danish.',
      'descAr': 'دانش شوكولاتة بالسمسم الأسود.',
      'price': 1.250,
      'currency': 'KWD',
      'category': 'Bakery',
      'icon': Icons.breakfast_dining,
    },
    {
      'name': 'Hazelnut Cruffin',
      'nameAr': 'كروفن بالبندق',
      'desc': 'Hazelnut chocolate cruffin.',
      'descAr': 'كروفن بالشوكولاتة والبندق.',
      'price': 1.250,
      'currency': 'KWD',
      'category': 'Bakery',
      'icon': Icons.cake,
    },
    {
      'name': 'Brownie',
      'nameAr': 'براوني',
      'desc': 'Chocolate caramel brownie.',
      'descAr': 'براوني شوكولاتة وكراميل.',
      'price': 1.000,
      'currency': 'KWD',
      'category': 'Bakery',
      'icon': Icons.cake,
    },
    {
      'name': 'Double Chocolate Cookie',
      'nameAr': 'كوكيز شوكولاتة مضاعفة',
      'desc': 'Fresh double chocolate cookies.',
      'descAr': 'كوكيز شوكولاتة مضاعفة طازجة.',
      'price': 0.500,
      'currency': 'KWD',
      'category': 'Bakery',
      'icon': Icons.breakfast_dining,
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    return menuItems.where((item) {
      final matchFilter =
          selectedFilter == 'All' || item['category'] == selectedFilter;
      final name = widget.isArabic
          ? (item['nameAr'] as String).toLowerCase()
          : (item['name'] as String).toLowerCase();
      final matchSearch =
          searchQuery.isEmpty || name.contains(searchQuery.toLowerCase());
      return matchFilter && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final filters = widget.isArabic
        ? ['الكل', 'ساخن', 'بارد', 'مخبوزات']
        : ['All', 'Hot', 'Cold', 'Bakery'];
    final filterKeys = ['All', 'Hot', 'Cold', 'Bakery'];

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.isArabic ? 'القائمة' : 'Menu',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B2314),
                        ),
                      ),
                      Text(
                        widget.isArabic
                            ? 'محضرة بأيدينا كل يوم.'
                            : 'Crafted in-house, every day.',
                        style: const TextStyle(
                            color: Color(0xFF9E8A7A), fontSize: 13),
                      ),
                    ],
                  ),
                  // Cart icon
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const CartScreen())),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: const Color(0xFFE8DDD0)),
                          ),
                          child: const Icon(Icons.shopping_bag_outlined,
                              color: Color(0xFF3B2314), size: 20),
                        ),
                      ),
                      if (cart.totalItems > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: const BoxDecoration(
                              color: Color(0xFF3B2314),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${cart.totalItems}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Search ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE8DDD0)),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => searchQuery = v),
                  decoration: InputDecoration(
                    hintText: widget.isArabic
                        ? 'ابحث عن مشروب أو حلوى...'
                        : 'Search drinks, pastries...',
                    hintStyle: const TextStyle(
                        color: Color(0xFFB0A090), fontSize: 14),
                    prefixIcon: const Icon(Icons.search,
                        color: Color(0xFF9E8A7A), size: 20),
                    border: InputBorder.none,
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Filter chips ──────────────────────────────────
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final isSelected = selectedFilter == filterKeys[i];
                  return GestureDetector(
                    onTap: () =>
                        setState(() => selectedFilter = filterKeys[i]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF3B2314)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: isSelected
                                ? const Color(0xFF3B2314)
                                : const Color(0xFFE8DDD0)),
                      ),
                      child: Text(
                        filters[i],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF9E8A7A),
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ── Items list ────────────────────────────────────
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filteredItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) =>
                    _buildItem(context, cart, filteredItems[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(
      BuildContext context, CartProvider cart, Map<String, dynamic> item) {
    final qty = cart.items
        .where((i) => i.name == item['name'])
        .fold(0, (sum, i) => sum + i.quantity);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8DDD0)),
      ),
      child: Row(
        children: [
          // Icon box
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF0E8DA),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(item['icon'] as IconData,
                color: const Color(0xFF8B6347), size: 26),
          ),
          const SizedBox(width: 14),
          // Name + desc
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isArabic
                      ? item['nameAr'] as String
                      : item['name'] as String,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Color(0xFF3B2314)),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.isArabic
                      ? item['descAr'] as String
                      : item['desc'] as String,
                  style: const TextStyle(
                      color: Color(0xFF9E8A7A), fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Price + Add button
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E8DA),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${item['currency']} ${(item['price'] as double).toStringAsFixed(3)}',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3B2314)),
                ),
              ),
              const SizedBox(height: 8),
              qty == 0
                  ? GestureDetector(
                      onTap: () =>
                          cart.addItem(item['name'], item['price']),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: Color(0xFF3B2314),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add,
                            color: Colors.white, size: 18),
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _CircleBtn(
                            icon: Icons.remove,
                            onTap: () => cart.removeItem(item['name'])),
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 8),
                          child: Text('$qty',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Color(0xFF3B2314))),
                        ),
                        _CircleBtn(
                            icon: Icons.add,
                            onTap: () =>
                                cart.addItem(item['name'], item['price'])),
                      ],
                    ),
            ],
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
          color: const Color(0xFF3B2314),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 16),
      ),
    );
  }
}
