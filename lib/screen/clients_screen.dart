import 'package:flutter/material.dart';
import 'hazan_menu_screen.dart';

class ClientsScreen extends StatelessWidget {
  const ClientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1a237e),
        title: Row(
          children: [
            Image.asset(
              'assets/march_logo.jpeg',
              height: 35,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.computer,
                color: Colors.white,
                size: 35,
              ),
            ),
            const SizedBox(width: 10),
            const Text('March Soft ERP',
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('العملاء',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1a237e))),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HazanMenuScreen()),
              ),
