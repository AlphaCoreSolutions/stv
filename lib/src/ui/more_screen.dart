// lib/src/ui/more_screen.dart
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:in_app_review/in_app_review.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});
  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> with TickerProviderStateMixin {
  late final AnimationController _screenCtrl;
  late final Animation<Offset> _screenOffset;

  late final AnimationController _listCtrl;
  final InAppReview _inAppReview = InAppReview.instance;

  final List<_MoreItem> _items = [
    _MoreItem(icon: MdiIcons.television, label: 'من نحن', route: '/about'),
    _MoreItem(
      icon: MdiIcons.trophyOutline,
      label: 'شاركنا رأيك (كأس العالم 2034)',
      route: null,
    ),
    _MoreItem(
      icon: MdiIcons.accountBadgeOutline,
      label: 'شاركنا موهبتك',
      route: null,
    ),
    _MoreItem(
      icon: MdiIcons.rocketLaunchOutline,
      label: 'عيش المغامرة معنا',
      route: null,
    ),
    _MoreItem(icon: Ionicons.globe_outline, label: 'منصة الخليج', route: null),
    _MoreItem(
      icon: MdiIcons.advertisements,
      label: 'للإعلان',
      route: '/advertise',
    ),
    _MoreItem(
      icon: MdiIcons.shieldLockOutline,
      label: 'سياسة الخصوصية',
      route: '/privacy',
    ),
    _MoreItem(icon: MdiIcons.starOutline, label: 'قيم التطبيق', route: 'rate'),
    _MoreItem(
      icon: Ionicons.share_outline,
      label: 'شارك التطبيق',
      route: 'share',
    ),
    _MoreItem(
      icon: Ionicons.headset_outline,
      label: 'تواصل معنا',
      route: '/contact',
    ),
  ];

  @override
  void initState() {
    super.initState();
    // screen‐enter slide
    _screenCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _screenOffset = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _screenCtrl, curve: Curves.easeOut));
    _screenCtrl.forward();

    // list stagger
    _listCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _screenCtrl.dispose();
    _listCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleItemTap(String? route) async {
    if (route == 'share') {
      await Share.share(
        'https://play.google.com/store/apps/details?id=com.yourappid',
        subject: 'حمل تطبيقنا من المتجر!',
      );
    } else if (route == 'rate') {
      if (await _inAppReview.isAvailable()) {
        _inAppReview.requestReview();
      } else {
        _inAppReview.openStoreListing(appStoreId: 'com.yourappid');
      }
    } else if (route != null) {
      Navigator.pushNamed(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _screenOffset,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            'المزيد',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: _items.length,
          itemBuilder: (context, i) {
            final item = _items[i];
            // stagger: each item delayed by 0.08s
            final start = i * 0.08;
            final end = (start + 0.4).clamp(0.0, 1.0);
            final anim = CurvedAnimation(
              parent: _listCtrl,
              curve: Interval(start, end, curve: Curves.easeOut),
            );
            return FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(anim),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: ListTile(
                    trailing: Icon(
                      item.icon,
                      color: Colors.grey.shade700,
                      textDirection: TextDirection.rtl,
                    ),
                    title: Text(
                      item.label,
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 14),
                    ),
                    onTap: () => _handleItemTap(item.route),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MoreItem {
  final IconData icon;
  final String label;
  final String? route;
  _MoreItem({required this.icon, required this.label, this.route});
}
