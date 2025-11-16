// beauty-app-pro/lib/pro_bookings_screen.dart

import 'package:flutter/material.dart';

class ProBookingsScreen extends StatelessWidget {
  const ProBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: const Center(child: Text('Bookings coming soon')),
    );
  }
}