import 'package:flutter/material.dart';
import '../ui/app_bottom_nav_bar.dart';
import '../ui/home_screen.dart';
import '../ui/podcast_screen.dart';
import '../ui/news_screen.dart';
import '../ui/partners_screen.dart';
import '../ui/more_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    late final Widget page;
    switch (settings.name) {
      case '/':
      case '/home':
        page = const HomeScreen();
        break;
      case '/podcast':
        page = const PodcastScreen();
        break;
      case '/news':
        page = const NewsScreen();
        break;
      case '/partners':
        page = const PartnersScreen();
        break;
      case '/more':
        page = const MoreScreen();
        break;
      default:
        page = const Scaffold(body: Center(child: Text('404: Page Not Found')));
    }

    // Wrap it in a Scaffold that always shows your nav-bar:
    return MaterialPageRoute(
      settings: settings,
      builder: (context) => Scaffold(
        // body is the real page
        body: SafeArea(child: page),
        // bottom nav is the same everywhere
        bottomNavigationBar: AppBottomNavBar(
          currentRoute: settings.name!,
          onItemTap: (route) {
            // replace so we don't stack the same nav
            Navigator.pushReplacementNamed(context, route);
          },
        ),
      ),
    );
  }
}
