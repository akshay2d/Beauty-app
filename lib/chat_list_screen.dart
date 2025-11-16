// beauty-app-pro/lib/chat_list_screen.dart

import 'package:flutter/material.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data – replace with Supabase later
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Priya Sharma',
        'message': 'What time is my appointment tomorrow...',
        'time': '2m ago',
        'unread': 2,
        'avatar': 'https://via.placeholder.com/60',
      },
      {
        'name': 'Anita Desai',
        'message': 'Thank you so much! The facial was amazing ...',
        'time': '15m ago',
        'unread': 0,
        'avatar': 'https://via.placeholder.com/60',
      },
      {
        'name': 'Neha Kapoor',
        'message': 'Do you have any slots available this we...',
        'time': '1h ago',
        'unread': 1,
        'avatar': 'https://via.placeholder.com/60',
      },
      {
        'name': 'Riya Mehta',
        'message': "I'd like to book a manicure session",
        'time': '3h ago',
        'unread': 0,
        'avatar': 'https://via.placeholder.com/60',
      },
      {
        'name': 'Kavya Patel',
        'message': 'Can I reschedule my appointment?',
        'time': 'Yesterday',
        'unread': 0,
        'avatar': 'https://via.placeholder.com/60',
      },
      {
        'name': 'Meera Singh',
        'message': 'What products do you recommend for dry s...',
        'time': 'Yesterday',
        'unread': 0,
        'avatar': 'https://via.placeholder.com/60',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4081),
        foregroundColor: Colors.white,
        title: const Text('Messages'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: chats.length,
        itemBuilder: (ctx, i) {
          final chat = chats[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat['avatar']),
            ),
            title: Text(
              chat['name'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              chat['message'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  chat['time'],
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                if (chat['unread'] > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9C27B0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      chat['unread'].toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ],
            ),
            onTap: () {
              // Navigate to chat
            },
          );
        },
      ),
    );
  }
}