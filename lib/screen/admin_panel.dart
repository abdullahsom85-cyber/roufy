import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C1810),
        title: const Row(
          children: [
            Icon(Icons.coffee_rounded, color: Color(0xFFD4A853), size: 22),
            SizedBox(width: 8),
            Text('OPT Admin',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18)),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFD4A853),
          labelColor: const Color(0xFFD4A853),
          unselectedLabelColor: Colors.white54,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Users'),
            Tab(text: 'Orders'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _OverviewTab(),
          _UsersTab(),
          _OrdersTab(),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  OVERVIEW TAB
// ════════════════════════════════════════════════════════════
class _OverviewTab extends StatelessWidget {
  const _OverviewTab();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator(
              color: Color(0xFF3B2314)));
        }

        final users = snapshot.data!.docs;
        int totalPoints = 0;
        double totalRevenue = 0;
        int totalOrders = 0;

        for (final user in users) {
          final data = user.data() as Map<String, dynamic>;
          totalPoints += (data['points'] as num?)?.toInt() ?? 0;
          totalRevenue += (data['totalSpent'] as num?)?.toDouble() ?? 0;
          final orders = data['orders'] as List?;
          totalOrders += orders?.length ?? 0;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text('Dashboard',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B2314))),
              const SizedBox(height: 20),

              // Stats grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
                children: [
                  _StatCard(
                    title: 'Total Users',
                    value: '${users.length}',
                    icon: Icons.people_rounded,
                    color: const Color(0xFF3B2314),
                  ),
                  _StatCard(
                    title: 'Total Revenue',
                    value: 'KWD ${totalRevenue.toStringAsFixed(3)}',
                    icon: Icons.payments_rounded,
                    color: const Color(0xFF2E7D32),
                  ),
                  _StatCard(
                    title: 'Total Orders',
                    value: '$totalOrders',
                    icon: Icons.receipt_long_rounded,
                    color: const Color(0xFF1565C0),
                  ),
                  _StatCard(
                    title: 'Points Issued',
                    value: '$totalPoints',
                    icon: Icons.stars_rounded,
                    color: const Color(0xFFD4A853),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Recent users
              const Text('Recent Users',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B2314))),
              const SizedBox(height: 12),

              for (final user in users.take(5))
                _UserRow(data: user.data() as Map<String, dynamic>),
            ],
          ),
        );
      },
    );
  }
}

// ════════════════════════════════════════════════════════════
//  USERS TAB
// ════════════════════════════════════════════════════════════
class _UsersTab extends StatelessWidget {
  const _UsersTab();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .orderBy('points', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator(
              color: Color(0xFF3B2314)));
        }

        final users = snapshot.data!.docs;

        if (users.isEmpty) {
          return const Center(
            child: Text('No users yet',
                style: TextStyle(color: Color(0xFF9E8A7A))),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: users.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) {
            final data = users[i].data() as Map<String, dynamic>;
            final points = (data['points'] as num?)?.toInt() ?? 0;
            final spent = (data['totalSpent'] as num?)?.toDouble() ?? 0;
            final orders = (data['orders'] as List?)?.length ?? 0;
            final name = data['displayName'] ?? data['email'] ?? 'Unknown';
            final email = data['email'] ?? '';
            final tier = _getTier(points);

            return Container(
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
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                            color: Color(0xFF3B2314),
                            shape: BoxShape.circle),
                        child: Center(
                          child: Text(
                            name.isNotEmpty
                                ? name[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Color(0xFF3B2314))),
                            Text(email,
                                style: const TextStyle(
                                    color: Color(0xFF9E8A7A),
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _tierColor(tier).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(tier,
                            style: TextStyle(
                                color: _tierColor(tier),
                                fontWeight: FontWeight.bold,
                                fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: Color(0xFFE8DDD0), height: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MiniStat(label: 'Points', value: '$points'),
                      _MiniStat(
                          label: 'Spent',
                          value: 'KWD ${spent.toStringAsFixed(3)}'),
                      _MiniStat(label: 'Orders', value: '$orders'),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String _getTier(int points) {
    if (points >= 5000) return 'Platinum';
    if (points >= 2000) return 'Gold';
    if (points >= 500) return 'Silver';
    return 'Bronze';
  }

  Color _tierColor(String tier) {
    switch (tier) {
      case 'Platinum': return const Color(0xFF4A90D9);
      case 'Gold': return const Color(0xFFD4A853);
      case 'Silver': return const Color(0xFF9E9E9E);
      default: return const Color(0xFFCD7F32);
    }
  }
}

// ════════════════════════════════════════════════════════════
//  ORDERS TAB
// ════════════════════════════════════════════════════════════
class _OrdersTab extends StatelessWidget {
  const _OrdersTab();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator(
              color: Color(0xFF3B2314)));
        }

        // جمع كل الأوردرات من كل اليوزرز
        final List<Map<String, dynamic>> allOrders = [];
        for (final doc in snapshot.data!.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final orders = data['orders'] as List? ?? [];
          final name = data['displayName'] ?? data['email'] ?? 'Unknown';
          for (final order in orders) {
            allOrders.add({
              ...Map<String, dynamic>.from(order as Map),
              'userName': name,
            });
          }
        }

        if (allOrders.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.receipt_long_outlined,
                    color: Color(0xFFB0A090), size: 48),
                SizedBox(height: 12),
                Text('No orders yet',
                    style: TextStyle(color: Color(0xFF9E8A7A))),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: allOrders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) {
            final order = allOrders[i];
            final items = order['items'] as List? ?? [];
            final total = (order['total'] as num?)?.toDouble() ?? 0;
            final points = (order['pointsEarned'] as num?)?.toInt() ?? 0;
            final userName = order['userName'] as String? ?? 'Unknown';

            return Container(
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
                      Row(
                        children: [
                          const Icon(Icons.person_outline,
                              color: Color(0xFF8B6347), size: 16),
                          const SizedBox(width: 6),
                          Text(userName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Color(0xFF3B2314))),
                        ],
                      ),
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
                            Text('+$points pts',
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
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${item['quantity']}× ${item['name']}',
                            style: const TextStyle(
                                fontSize: 13, color: Color(0xFF3B2314)),
                          ),
                          Text(
                            'KWD ${((item['price'] as num) * (item['quantity'] as num)).toStringAsFixed(3)}',
                            style: const TextStyle(
                                fontSize: 13, color: Color(0xFF9E8A7A)),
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
                        'KWD ${total.toStringAsFixed(3)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3B2314)),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Helper Widgets
// ════════════════════════════════════════════════════════════
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8DDD0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: color)),
              Text(title,
                  style: const TextStyle(
                      color: Color(0xFF9E8A7A), fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}

class _UserRow extends StatelessWidget {
  final Map<String, dynamic> data;
  const _UserRow({required this.data});

  @override
  Widget build(BuildContext context) {
    final name = data['displayName'] ?? data['email'] ?? 'Unknown';
    final points = (data['points'] as num?)?.toInt() ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8DDD0)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
                color: Color(0xFF3B2314), shape: BoxShape.circle),
            child: Center(
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(name,
                style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3B2314))),
          ),
          Row(
            children: [
              const Icon(Icons.stars_rounded,
                  color: Color(0xFFD4A853), size: 16),
              const SizedBox(width: 4),
              Text('$points pts',
                  style: const TextStyle(
                      color: Color(0xFF8B6347),
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF3B2314))),
        Text(label,
            style:
                const TextStyle(color: Color(0xFF9E8A7A), fontSize: 11)),
      ],
    );
  }
}
