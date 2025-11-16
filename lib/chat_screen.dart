// beauty-app-pro/lib/chat_screen.dart

import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String customerName;
  final String customerAvatar;

  const ChatScreen({
    super.key,
    required this.customerName,
    required this.customerAvatar,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hi! I wanted to ask about your hair styling service',
      'isProvider': false,
      'time': '10:30 AM',
    },
    {
      'text': "Hello! Of course, I'd be happy to help. What would you like to know?",
      'isProvider': true,
      'time': '10:31 AM',
    },
    {
      'text': 'Do you have any slots available this weekend?',
      'isProvider': false,
      'time': '10:32 AM',
    },
    {
      'text': 'Yes! I have openings on Saturday at 2 PM and Sunday at 11 AM. Which works better for you?',
      'isProvider': true,
      'time': '10:33 AM',
    },
    {
      'text': 'Saturday at 2 PM would be perfect!',
      'isProvider': false,
      'time': '10:35 AM',
    },
    {
      'text': 'Great! I’ve reserved that slot for you. Looking forward to seeing you then! 🌟',
      'isProvider': true,
      'time': '10:36 AM',
    },
  ];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _messages.add({
        'text': _controller.text.trim(),
        'isProvider': true,
        'time': TimeOfDay.now().format(context),
      });
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4081),
        foregroundColor: Colors.white,
        leading: const BackButton(),
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(widget.customerAvatar),
            ),
            const SizedBox(width: 8),
            Text(widget.customerName),
          ],
        ),
      ),
      body: Column(
        children: [
          // Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) {
                final msg = _messages[i];
                final isProvider = msg['isProvider'] as bool;

                return Align(
                  alignment: isProvider ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isProvider ? const Color(0xFFE91E63) : Colors.grey[200],
                      borderRadius: BorderRadius.circular(18),
                    ),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg['text'],
                          style: TextStyle(
                            color: isProvider ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg['time'],
                          style: TextStyle(
                            color: isProvider ? Colors.white70 : Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  backgroundColor: const Color(0xFF9C27B0),
                  mini: true,
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}