import 'package:flutter/material.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../chats/chat_list_page.dart';
import '../profile/profile_page.dart';
import '../stories/stories_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ChatListPage(),
    const StoriesPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: settings.primaryColor,
        unselectedItemColor: settings.onSurfaceColor.withValues(alpha: 0.6),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_stories),
            label: 'Stories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
