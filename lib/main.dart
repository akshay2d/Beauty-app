// beauty-app-pro/lib/main.dart

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pro_login_screen.dart';
import 'pro_dashboard_screen.dart';
import 'pro_profile_screen.dart';
import 'pro_bookings_screen.dart';
import 'chat_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ylplopmkbairimcwdbim.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlscGxvcG1rYmFpcmltY3dkYmltIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjEyNzI5MTcsImV4cCI6MjA3Njg0ODkxN30.hoanaiJmdsPKHOPOLoBRkgJbcT4wtrS6I-l9iES6PL0',
  );

  // ←←← END OF 5 LINES ←←←

  runApp(const BeautyProApp());
}
class BeautyProApp extends StatelessWidget {
  const BeautyProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BeautyPro Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      initialRoute: '/login',
      routes: {
        '/login': (context) => ProLoginScreen(),
        '/dashboard': (context) => ProDashboardScreen(),
        '/profile': (context) => ProProfileScreen(),
        '/bookings': (context) => ProBookingsScreen(),
        '/chat': (context) => ChatScreen(customerName: 'Priya', customerAvatar: ''),
      },
    );
  }
}