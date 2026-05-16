import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRScreen extends StatelessWidget {
  final String? displayName;
  const QRScreen({super.key, this.displayName});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = displayName ??
        user?.displayName ??
        user?.email?.split('@').first ??
        'User';
    final uid = user?.uid ?? '00000000';
    final shortId =
        'OPT-${uid.substring(0, 4).toUpperCase()}-${uid.substring(4, 8).toUpperCase()}';

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),
              const Text(
                'My QR code',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B2314),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Show this at the counter to earn points.',
                style: TextStyle(color: Color(0xFF9E8A7A), fontSize: 14),
              ),
              const SizedBox(height: 40),
              Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.coffee_rounded,
                                  color: Color(0xFF3B2314), size: 20),
                              SizedBox(width: 8),
                              Text(
                                'O P T',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  letterSpacing: 3,
                                  color: Color(0xFF3B2314),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3CD),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Gold',
                              style: TextStyle(
                                color: Color(0xFF8B6347),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      QrImageView(
                        data: uid,
                        version: QrVersions.auto,
                        size: 220,
                        backgroundColor: Colors.white,
                        eyeStyle: const QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: Color(0xFF2C1810),
                        ),
                        dataModuleStyle: const QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: Color(0xFF2C1810),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF3B2314),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ID $shortId',
                        style: const TextStyle(
                          color: Color(0xFF9E8A7A),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Row(
                children: [
                  Icon(Icons.lightbulb_outline,
                      color: Color(0xFF9E8A7A), size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tip: turn up your screen brightness for faster scans.',
                      style: TextStyle(color: Color(0xFF9E8A7A), fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
