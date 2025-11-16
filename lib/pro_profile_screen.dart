// beauty-app-pro/lib/pro_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProProfileScreen extends StatefulWidget {
  const ProProfileScreen({super.key});
  @override
  State<ProProfileScreen> createState() => _ProProfileScreenState();
}

class _ProProfileScreenState extends State<ProProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  String _businessType = 'Individual';
  String _category = '';
  bool _isBusy = false;

  final _upiController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ifscController = TextEditingController();

  final List<String> _businessTypes = ['Individual', 'Business'];
  List<String> _categoryNames = [];

  String? _authId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAuthId();
  }

  Future<void> _loadAuthId() async {
    final prefs = await SharedPreferences.getInstance();
    _authId = prefs.getString('provider_id');
    if (_authId != null) {
      await _loadCategories();
      await _loadProfile();
    }
    setState(() => _loading = false);
  }

  Future<void> _loadCategories() async {
    final data = await Supabase.instance.client.from('categories').select('name');
    setState(() {
      _categoryNames = data.map((e) => e['name'] as String).toList();
      if (_categoryNames.isNotEmpty && _category.isEmpty) {
        _category = _categoryNames[0];
      }
    });
  }

  Future<void> _loadProfile() async {
    if (_authId == null) return; // YOUR FIX

    final data = await Supabase.instance.client
        .from('providers')
        .select()
        .eq('auth_id', _authId!) // YOUR FIX
        .single();

    _nameController.text = data['name'] ?? '';
    _phoneController.text = data['phone'] ?? '';
    _locationController.text = data['location'] ?? '';
    _businessType = data['business_type'] ?? 'Individual';
    _category = data['category'] ?? _categoryNames[0];
    _isBusy = data['is_busy'] ?? false;

    _upiController.text = data['upi_id'] ?? '';
    _bankNameController.text = data['bank_name'] ?? '';
    _accountNumberController.text = data['account_number'] ?? '';
    _ifscController.text = data['ifsc_code'] ?? '';
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    await Supabase.instance.client.from('providers').upsert({
      'auth_id': _authId,
      'name': _nameController.text,
      'phone': _phoneController.text,
      'location': _locationController.text,
      'business_type': _businessType,
      'category': _category,
      'is_busy': _isBusy,
      'upi_id': _upiController.text,
      'bank_name': _bankNameController.text,
      'account_number': _accountNumberController.text,
      'ifsc_code': _ifscController.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved!'), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4081),
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://via.placeholder.com/100'),
                ),
              ),
              const SizedBox(height: 24),

              const Text('Name', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              const Text('Phone', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              const Text('Location', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              const Text('Business Type', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _businessType,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                items: _businessTypes.map((t) {
                  return DropdownMenuItem(value: t, child: Text(t));
                }).toList(),
                onChanged: (value) => setState(() => _businessType = value!),
              ),
              const SizedBox(height: 16),

              const Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _categoryNames.isNotEmpty ? _category : null,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                items: _categoryNames.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (value) => setState(() => _category = value!),
              ),
              const SizedBox(height: 16),

              const Text('Mark as Busy', style: TextStyle(fontWeight: FontWeight.bold)),
              SwitchListTile(
                title: const Text('Busy'),
                value: _isBusy,
                onChanged: (value) => setState(() => _isBusy = value),
              ),
              const SizedBox(height: 30),

              const Text(
                'Settlement Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE91E63)),
              ),
              const SizedBox(height: 16),

              const Text('UPI ID', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _upiController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
              ),
              const SizedBox(height: 16),

              const Text('Bank Name', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _bankNameController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
              ),
              const SizedBox(height: 16),

              const Text('Account Number', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _accountNumberController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),

              const Text('IFSC Code', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _ifscController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9C27B0),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Save Profile', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}