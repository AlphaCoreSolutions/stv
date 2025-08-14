// lib/src/ui/root_screen.dart
import 'package:flutter/material.dart';
import 'package:stv/src/ui/contact_screen.dart';
import 'package:stv/src/ui/home_screen.dart';
import 'package:stv/src/ui/more_screen.dart';
import 'package:stv/src/ui/news_screen.dart';
import 'package:stv/src/ui/partners_screen.dart';
import 'package:stv/src/ui/podcast_screen.dart';
import 'package:stv/src/ui/privacy_policy_screen.dart';
import 'app_bottom_nav_bar.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});
  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  // route names—these drive which tab is highlighted
  static const _routes = [
    '/home',
    '/podcast',
    '/news',
    '/partners',
    '/more',
    '/privacy',
    '/contact',
  ];

  // your five page bodies (no Scaffold or nav inside them)
  static const _pages = [
    HomeScreen(),
    PodcastScreen(),
    NewsScreen(),
    PartnersScreen(),
    MoreScreen(),
    PrivacyPolicyScreen(),
    ContactScreen(),
  ];

  int _currentIndex = 0;

  void _onNavTap(String routeName) {
    final newIndex = _routes.indexOf(routeName);
    if (newIndex != -1 && newIndex != _currentIndex) {
      setState(() => _currentIndex = newIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: AppBottomNavBar(
        currentRoute: _routes[_currentIndex],
        onItemTap: _onNavTap,
      ),
    );
  }
}
