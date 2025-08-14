// lib/src/ui/news_screen.dart
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});
  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> with TickerProviderStateMixin {
  late final AnimationController _entranceCtrl;
  late final Animation<Offset> _slideAnim;

  // ——— Manually add each entry here ———
  final List<_NewsEntry> _entries = [
    _NewsEntry(
      logo: 'lib/images/sada1.png',
      avatar: 'lib/images/sadastv.png',
      title: 'مقدم البرنامج',
      host: 'يحيى المنصوري',
      description:
          'هذا وصف الحلقة. يمكنك إضافة المزيد من التفاصيل هنا حسب الحاجة.',
      time: '11:30 ص',
    ),
    _NewsEntry(
      logo: 'lib/images/sada2.png',
      avatar: 'lib/images/sadastv.png',
      title: 'مقدم البرنامج',
      host: 'يحيى المنصوري',
      description:
          'هذا وصف الحلقة. يمكنك إضافة المزيد من التفاصيل هنا حسب الحاجة.',
      time: '11:30 ص',
    ),
    _NewsEntry(
      logo: 'lib/images/sada3.png',
      avatar: 'lib/images/sadastv.png',
      title: 'مقدم البرنامج',
      host: 'يحيى المنصوري',
      description:
          'هذا وصف الحلقة. يمكنك إضافة المزيد من التفاصيل هنا حسب الحاجة.',
      time: '11:30 ص',
    ),
    _NewsEntry(
      logo: 'lib/images/sada4.png',
      avatar: 'lib/images/sadastv.png',
      title: 'مقدم البرنامج',
      host: 'يحيى المنصوري',
      description:
          'هذا وصف الحلقة. يمكنك إضافة المزيد من التفاصيل هنا حسب الحاجة.',
      time: '11:30 ص',
    ),
    _NewsEntry(
      logo: 'lib/images/sada5.png',
      avatar: 'lib/images/sadastv.png',
      title: 'مقدم البرنامج',
      host: 'يحيى المنصوري',
      description:
          'هذا وصف الحلقة. يمكنك إضافة المزيد من التفاصيل هنا حسب الحاجة.',
      time: '11:30 ص',
    ),
    // …etc…
  ];

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut));
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnim,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              'جديدنا',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          body: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: _entries.length,
            separatorBuilder: (_, __) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(height: 1, color: Colors.grey.shade300),
            ),
            itemBuilder: (context, i) {
              final e = _entries[i];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1) Person avatar on the right:
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage(e.avatar),
                    ),
                    const SizedBox(width: 12),

                    // 2) Text content in the middle:
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            e.title,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            e.host,
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            e.description,
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontSize: 12, height: 1.5),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              // time first
                              Text(
                                e.time,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(
                                  Ionicons.share_outline,
                                  size: 20,
                                ),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: const Icon(
                                  Ionicons.notifications_outline,
                                  size: 20,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),

                    // 3) Channel logo on the left:
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        e.logo,
                        width: 48,
                        height: 48,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NewsEntry {
  final String logo, avatar, title, host, description, time;
  _NewsEntry({
    required this.logo,
    required this.avatar,
    required this.title,
    required this.host,
    required this.description,
    required this.time,
  });
}
