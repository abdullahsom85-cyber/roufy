import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';
import 'menu_screen.dart';
import 'qr_screen.dart';
import 'loyalty_screen.dart';
import 'admin_panel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  bool isArabic = false;

  User? get _user => FirebaseAuth.instance.currentUser;

  String get _displayName => _user?.displayName ?? _user?.email?.split('@').first ?? 'User';
  String get _email => _user?.email ?? '';
  String get _initials {
    final name = _displayName;
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  List<Widget> get screens => [
        OPTHomeTab(isArabic: isArabic, displayName: _displayName, initials: _initials),
        MenuScreen(isArabic: isArabic),
        const PointsScreen(),
        QRScreen(displayName: _displayName),
        ProfileScreen(
          isArabic: isArabic,
          onToggleLanguage: _toggleLanguage,
          displayName: _displayName,
          email: _email,
          initials: _initials,
        ),
      ];

  void _toggleLanguage() => setState(() => isArabic = !isArabic);

  List<String> get labels => isArabic
      ? ['الرئيسية', 'القائمة', 'النقاط', 'الـ QR', 'الملف']
      : ['Home', 'Menu', 'Points', 'My QR', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5EFE6),
        body: screens[currentIndex],
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  Widget _buildBottomNav() {
    final icons = [
      Icons.home_rounded,
      Icons.coffee_rounded,
      Icons.stars_rounded,
      Icons.qr_code_rounded,
      Icons.person_rounded,
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE8DDD0), width: 1)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(5, (i) {
              final selected = currentIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => currentIndex = i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      i == 3
                          ? Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFF3B2314)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                icons[i],
                                size: 22,
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFFB0A090),
                              ),
                            )
                          : Icon(
                              icons[i],
                              size: 22,
                              color: selected
                                  ? const Color(0xFF3B2314)
                                  : const Color(0xFFB0A090),
                            ),
                      const SizedBox(height: 2),
                      Text(
                        labels[i],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          color: selected
                              ? const Color(0xFF3B2314)
                              : const Color(0xFFB0A090),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  HOME TAB
// ════════════════════════════════════════════════════════════
class OPTHomeTab extends StatelessWidget {
  final bool isArabic;
  final String displayName;
  final String initials;
  const OPTHomeTab({super.key, required this.isArabic, required this.displayName, required this.initials});

  static const _popularItems = [
    {
      'name': 'Espresso',
      'nameAr': 'إسبريسو',
      'desc': 'Single shot of our signature',
      'descAr': 'جرعة واحدة من تحميصنا الداكن',
      'price': 'KWD 1.500',
      'icon': Icons.coffee,
    },
    {
      'name': 'Caffè Latte',
      'nameAr': 'كافيه لاتيه',
      'desc': 'Smooth espresso with steamed milk',
      'descAr': 'إسبريسو ناعم مع حليب مبخر',
      'price': 'KWD 1.500',
      'icon': Icons.local_cafe,
    },
    {
      'name': 'Cappuccino',
      'nameAr': 'كابتشينو',
      'desc': 'Espresso, steamed milk and thick foam',
      'descAr': 'إسبريسو وحليب مبخر مع طبقة رغوة',
      'price': 'KWD 1.500',
      'icon': Icons.emoji_food_beverage,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8DDD0),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(initials,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3B2314),
                                fontSize: 14)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic ? 'صباح الخير' : 'Good morning',
                          style: const TextStyle(
                              color: Color(0xFF9E8A7A), fontSize: 13),
                        ),
                        Text(displayName,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF3B2314))),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE0D5C8)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.language, size: 16, color: Color(0xFF3B2314)),
                      const SizedBox(width: 6),
                      Text(isArabic ? 'English' : 'العربية',
                          style: const TextStyle(fontSize: 13, color: Color(0xFF3B2314))),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2C1810),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.workspace_premium,
                                color: Color(0xFFD4A853), size: 16),
                            const SizedBox(width: 6),
                            Text(
                              isArabic ? 'عضو ذهبي' : 'Gold member',
                              style: const TextStyle(
                                  color: Color(0xFFD4A853),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      const Text('O P T',
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              letterSpacing: 4,
                              fontWeight: FontWeight.w300)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    isArabic ? 'النقاط المتاحة' : 'Available points',
                    style: const TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Consumer<CartProvider>(
                    builder: (_, cart, __) => Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${cart.totalPoints}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                height: 1)),
                        const SizedBox(width: 6),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Text('pts',
                              style: TextStyle(color: Colors.white60, fontSize: 16)),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: Colors.white12, height: 32),
                  Consumer<CartProvider>(
                    builder: (_, cart, __) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isArabic ? 'إجمالي الإنفاق' : 'Total spent',
                              style: const TextStyle(color: Colors.white54, fontSize: 12),
                            ),
                            Text(
                              'KWD ${cart.totalSpent.toStringAsFixed(3)}',
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF2C1810),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          ),
                          icon: const Icon(Icons.qr_code, size: 18),
                          label: Text(isArabic ? 'عرض QR' : 'Show QR',
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              isArabic ? 'إجراءات سريعة' : 'Quick actions',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF3B2314)),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _QuickAction(
                    icon: Icons.coffee_rounded,
                    label: isArabic ? 'تصفح القائمة' : 'Browse menu'),
                const SizedBox(width: 12),
                _QuickAction(
                    icon: Icons.qr_code_rounded,
                    label: isArabic ? 'QR الخاص بي' : 'Show my QR'),
                const SizedBox(width: 12),
                _QuickAction(
                    icon: Icons.history_rounded,
                    label: isArabic ? 'نقاطي' : 'My points'),
              ],
            ),

            const SizedBox(height: 28),

            Text(
              isArabic ? 'عرض اليوم' : "Today's offer",
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF3B2314)),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF3E8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE8DDD0)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8DDD0),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.local_offer_rounded,
                        color: Color(0xFF8B6347), size: 26),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic ? 'ثلاثاء النقاط المضاعفة' : 'Double points Tuesday',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Color(0xFF3B2314)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isArabic
                            ? 'اكسب ضعف النقاط على كل كوب، طوال اليوم.'
                            : 'Earn 2× on every cup, all day.',
                        style: const TextStyle(color: Color(0xFF9E8A7A), fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isArabic ? 'الأكثر طلباً في OPT' : 'Popular at OPT',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF3B2314)),
                ),
                Text(
                  isArabic ? 'عرض الكل' : 'See all',
                  style: const TextStyle(color: Color(0xFF8B6347), fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 14),

            for (final item in _popularItems)
              _PopularItem(item: item, isArabic: isArabic),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// ── Quick Action Button ───────────────────────────────────
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const _QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE8DDD0)),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF3B2314), size: 24),
            const SizedBox(height: 8),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF3B2314),
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

// ── Popular Item Row ──────────────────────────────────────
class _PopularItem extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool isArabic;
  const _PopularItem({required this.item, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8DDD0)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFF0E8DA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item['icon'] as IconData,
                color: const Color(0xFF8B6347), size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? item['nameAr'] as String : item['name'] as String,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Color(0xFF3B2314)),
                ),
                const SizedBox(height: 3),
                Text(
                  isArabic ? item['descAr'] as String : item['desc'] as String,
                  style: const TextStyle(color: Color(0xFF9E8A7A), fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF0E8DA),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item['price'] as String,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3B2314)),
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  POINTS SCREEN
// ════════════════════════════════════════════════════════════
class PointsScreen extends StatelessWidget {
  const PointsScreen({super.key});

  String _formatDate(DateTime d) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}  ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text('My Points',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B2314))),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C1810),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Available Points',
                        style: TextStyle(color: Colors.white54, fontSize: 13)),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${cart.totalPoints}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 52,
                              fontWeight: FontWeight.bold,
                              height: 1),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 8, left: 6),
                          child: Text('pts',
                              style: TextStyle(color: Colors.white60, fontSize: 16)),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white12, height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Total Spent',
                                style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text(
                              'KWD ${cart.totalSpent.toStringAsFixed(3)}',
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('Orders',
                                style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text(
                              '${cart.orders.length}',
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E8),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFF0D890)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.stars_rounded, color: Color(0xFFD4A853), size: 20),
                    SizedBox(width: 10),
                    Text(
                      'Every KWD 1 = 10 points',
                      style: TextStyle(
                          color: Color(0xFF8B6347),
                          fontWeight: FontWeight.w600,
                          fontSize: 13),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text('Order History',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B2314))),
              const SizedBox(height: 14),

              if (cart.orders.isEmpty)
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8DDD0)),
                  ),
                  child: const Center(
                    child: Column(
                      children: [
                        Icon(Icons.receipt_long_outlined,
                            color: Color(0xFFB0A090), size: 40),
                        SizedBox(height: 12),
                        Text('No orders yet',
                            style: TextStyle(
                                color: Color(0xFF9E8A7A),
                                fontWeight: FontWeight.w500)),
                        SizedBox(height: 4),
                        Text('Place an order to earn points!',
                            style: TextStyle(color: Color(0xFFB0A090), fontSize: 12)),
                      ],
                    ),
                  ),
                )
              else
                for (final order in cart.orders)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE8DDD0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(_formatDate(order.date),
                                style: const TextStyle(
                                    color: Color(0xFF9E8A7A), fontSize: 12)),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF8E8),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.stars_rounded,
                                      color: Color(0xFFD4A853), size: 14),
                                  const SizedBox(width: 4),
                                  Text('+${order.pointsEarned} pts',
                                      style: const TextStyle(
                                          color: Color(0xFF8B6347),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(color: Color(0xFFE8DDD0), height: 1),
                        const SizedBox(height: 10),
                        for (final item in order.items)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.coffee_rounded,
                                        color: Color(0xFF8B6347), size: 16),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${item.quantity}× ${item.name}',
                                      style: const TextStyle(
                                          fontSize: 13, color: Color(0xFF3B2314)),
                                    ),
                                  ],
                                ),
                                Text(
                                  'KWD ${(item.price * item.quantity).toStringAsFixed(3)}',
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF3B2314),
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        const Divider(color: Color(0xFFE8DDD0), height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF3B2314))),
                            Text(
                              'KWD ${order.total.toStringAsFixed(3)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3B2314)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  PROFILE SCREEN
// ════════════════════════════════════════════════════════════
class ProfileScreen extends StatefulWidget {
  final bool isArabic;
  final VoidCallback onToggleLanguage;
  final String displayName;
  final String email;
  final String initials;
  const ProfileScreen({
    super.key,
    required this.isArabic,
    required this.onToggleLanguage,
    required this.displayName,
    required this.email,
    required this.initials,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                widget.isArabic ? 'الملف الشخصي' : 'Profile',
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3B2314)),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE8DDD0)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: const BoxDecoration(
                          color: Color(0xFF3B2314), shape: BoxShape.circle),
                      child: Center(
                        child: Text(widget.initials,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.displayName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Color(0xFF3B2314))),
                          Text(widget.email,
                              style: const TextStyle(
                                  color: Color(0xFF9E8A7A), fontSize: 13)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3CD),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.isArabic ? 'عضو ذهبي' : 'Gold member',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF8B6347),
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SettingsTile(
                  icon: Icons.person_outline,
                  label: widget.isArabic ? 'البيانات الشخصية' : 'Personal info'),
              _SettingsTile(
                  icon: Icons.notifications_none,
                  label: widget.isArabic ? 'الإشعارات' : 'Notifications',
                  trailing: Switch(
                    value: _notificationsEnabled,
                    onChanged: (val) =>
                        setState(() => _notificationsEnabled = val),
                    activeColor: const Color(0xFF3B2314),
                  )),
              _SettingsTile(
                  icon: Icons.workspace_premium,
                  label: widget.isArabic ? 'مستويات الولاء' : 'Loyalty Tiers',
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LoyaltyScreen()))),
              _SettingsTile(
                  icon: Icons.language,
                  label: widget.isArabic ? 'اللغة' : 'Language',
                  subtitle: widget.isArabic ? 'العربية' : 'Arabic',
                  onTap: widget.onToggleLanguage),
              const SizedBox(height: 16),
              if (widget.email.contains('admin') ||
                  widget.email == 'opt@optcoffee.com')
                _SettingsTile(
                    icon: Icons.admin_panel_settings_outlined,
                    label: 'Admin Panel',
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AdminPanel()))),
              const SizedBox(height: 16),
              _SettingsTile(
                  icon: Icons.help_outline,
                  label: widget.isArabic ? 'المساعدة والدعم' : 'Help & Support'),
              _SettingsTile(
                  icon: Icons.shield_outlined,
                  label: widget.isArabic ? 'سياسة الخصوصية' : 'Privacy Policy'),
              _SettingsTile(
                  icon: Icons.info_outline,
                  label: widget.isArabic ? 'حول OPT' : 'About OPT'),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, '/');
                  },
                  icon: const Icon(Icons.logout,
                      color: Color(0xFFD64545), size: 18),
                  label: Text(
                    widget.isArabic ? 'تسجيل الخروج' : 'Log out',
                    style: const TextStyle(
                        color: Color(0xFFD64545), fontWeight: FontWeight.w600),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: Color(0xFFFFD0D0))),
                    backgroundColor: const Color(0xFFFFF5F5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  widget.isArabic ? 'OPT الإصدار 1.0.0' : 'OPT version 1.0.0',
                  style: const TextStyle(color: Color(0xFFB0A090), fontSize: 12),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8DDD0)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFF0E8DA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF8B6347), size: 18),
        ),
        title: Text(label,
            style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF3B2314),
                fontWeight: FontWeight.w500)),
        subtitle: subtitle != null
            ? Text(subtitle!,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF9E8A7A)))
            : null,
        trailing: trailing ??
            const Icon(Icons.chevron_right,
                color: Color(0xFFB0A090), size: 20),
      ),
    );
  }
}