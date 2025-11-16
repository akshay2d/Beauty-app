// beauty-app-pro/lib/pro_dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProDashboardScreen extends StatefulWidget {
  const ProDashboardScreen({super.key});
  @override
  State<ProDashboardScreen> createState() => _ProDashboardScreenState();
}

class _ProDashboardScreenState extends State<ProDashboardScreen> {
  List bookings = [];
  bool loading = true;
  String? _authId;

  @override
  void initState() {
    super.initState();
    _loadAuthId();
  }

  Future<void> _loadAuthId() async {
    final prefs = await SharedPreferences.getInstance();
    _authId = prefs.getString('provider_id');
    if (_authId != null) {
      _fetchBookings();
    } else {
      setState(() => loading = false);
    }
  }

  Future<void> _fetchBookings() async {
    if (_authId == null) return; // YOUR FIX

    setState(() => loading = true);
    try {
      final data = await Supabase.instance.client
          .from('booked_services')
          .select('*, provider_services!inner(name, price, discount_percent)')
          .eq('status', 'deposit_paid')
          .eq('provider_id', _authId!) // YOUR FIX
          .order('created_at', ascending: false);

      setState(() {
        bookings = data;
        loading = false;
      });
    } catch (e) {
      print('FETCH ERROR: $e');
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4081),
        title: const Text('Pro Dashboard'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : bookings.isEmpty
              ? const Center(child: Text('No pending bookings'))
              : RefreshIndicator(
                  onRefresh: _fetchBookings,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookings.length,
                    itemBuilder: (ctx, i) {
                      final b = bookings[i];
                      final s = b['provider_services'];
                      final discounted = s['price'] * (1 - (s['discount_percent'] ?? 0) / 100);

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s['name'],
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text('Customer ID: ${b['customer_id']}'),
                              Text('Nov ${i + 1}, 2025 at ${i + 10}:00 AM'),
                              const SizedBox(height: 8),
                              Text(
                                '₹${discounted.toStringAsFixed(0)}',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Assign logic
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF9C27B0),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: const Text('Assign', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}