import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';

class LoyaltyScreen extends StatelessWidget {
  const LoyaltyScreen({super.key});

  static const _tiers = [
    {
      'name': 'Bronze',
      'nameAr': 'برونزي',
      'min': 0,
      'max': 499,
      'color': Color(0xFFCD7F32),
      'icon': Icons.workspace_premium,
      'perks': ['Access to menu', 'Earn 10 pts per KWD'],
    },
    {
      'name': 'Silver',
      'nameAr': 'فضي',
      'min': 500,
      'max': 1999,
      'color': Color(0xFF9E9E9E),
      'icon': Icons.workspace_premium,
      'perks': ['All Bronze perks', 'Birthday bonus points', 'Early access to offers'],
    },
    {
      'name': 'Gold',
      'nameAr': 'ذهبي',
      'min': 2000,
      'max': 4999,
      'color': Color(0xFFD4A853),
      'icon': Icons.workspace_premium,
      'perks': ['All Silver perks', 'Free drink monthly', 'Priority service'],
    },
    {
      'name': 'Platinum',
      'nameAr': 'بلاتيني',
      'min': 5000,
      'max': 999999,
      'color': Color(0xFF4A90D9),
      'icon': Icons.diamond,
      'perks': ['All Gold perks', 'Exclusive events', 'Personal barista', 'Free monthly box'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final points = cart.totalPoints;
    final currentTier = cart.tier;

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
        title: const Text('Loyalty Tiers',
            style: TextStyle(
                color: Color(0xFF3B2314),
                fontWeight: FontWeight.bold,
                fontSize: 20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── Current status card ──────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2C1810),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.workspace_premium,
                      color: Color(0xFFD4A853), size: 48),
                  const SizedBox(height: 12),
                  Text(
                    currentTier,
                    style: const TextStyle(
                        color: Color(0xFFD4A853),
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$points pts',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  // Progress bar
                  if (points < 5000) ...[
                    _ProgressBar(points: points),
                    const SizedBox(height: 8),
                    Text(
                      '${cart.nextTierPoints - points} pts to next tier',
                      style: const TextStyle(
                          color: Colors.white54, fontSize: 12),
                    ),
                  ] else
                    const Text(
                      '🎉 Maximum tier reached!',
                      style: TextStyle(color: Color(0xFFD4A853)),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Tiers list ───────────────────────────────────
            for (final tier in _tiers)
              _TierCard(
                tier: tier,
                isActive: currentTier == tier['name'],
                isUnlocked: points >= (tier['min'] as int),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final int points;
  const _ProgressBar({required this.points});

  double get progress {
    if (points < 500) return points / 500;
    if (points < 2000) return (points - 500) / 1500;
    if (points < 5000) return (points - 2000) / 3000;
    return 1.0;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: LinearProgressIndicator(
        value: progress.clamp(0.0, 1.0),
        backgroundColor: Colors.white12,
        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4A853)),
        minHeight: 8,
      ),
    );
  }
}

class _TierCard extends StatelessWidget {
  final Map<String, dynamic> tier;
  final bool isActive;
  final bool isUnlocked;

  const _TierCard({
    required this.tier,
    required this.isActive,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    final color = tier['color'] as Color;
    final perks = tier['perks'] as List<String>;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isActive ? color.withOpacity(0.08) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive ? color : const Color(0xFFE8DDD0),
          width: isActive ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(tier['icon'] as IconData,
                  color: isUnlocked ? color : const Color(0xFFB0A090),
                  size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          tier['name'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isUnlocked
                                ? const Color(0xFF3B2314)
                                : const Color(0xFFB0A090),
                          ),
                        ),
                        if (isActive) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text('Current',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      '${tier['min']} - ${tier['max'] == 999999 ? '∞' : tier['max']} pts',
                      style: const TextStyle(
                          color: Color(0xFF9E8A7A), fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(
                isUnlocked ? Icons.lock_open_rounded : Icons.lock_rounded,
                color: isUnlocked ? color : const Color(0xFFB0A090),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFE8DDD0), height: 1),
          const SizedBox(height: 12),
          for (final perk in perks)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(Icons.check_circle_rounded,
                      size: 16,
                      color: isUnlocked ? color : const Color(0xFFB0A090)),
                  const SizedBox(width: 8),
                  Text(
                    perk,
                    style: TextStyle(
                      fontSize: 13,
                      color: isUnlocked
                          ? const Color(0xFF3B2314)
                          : const Color(0xFFB0A090),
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
