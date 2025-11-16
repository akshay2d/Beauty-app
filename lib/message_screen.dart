// beauty-app-pro/lib/massage_screen.dart

import 'package:flutter/material.dart';

class MassageScreen extends StatelessWidget {
  final String providerId;
  final String customerId;

  const MassageScreen({
    super.key,
    required this.providerId,
    required this.customerId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A1B9A),
        title: const Text('Massage Booking'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Provider ID: $providerId'),
            const SizedBox(height: 8),
            Text('Customer ID: $customerId'),
            const SizedBox(height: 16),
            const Text('Massage booking screen – coming soon'),
          ],
        ),
      ),
    );
  }
}