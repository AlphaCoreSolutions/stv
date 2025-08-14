// lib/src/ui/partners_screen.dart
import 'package:flutter/material.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});
  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen>
    with TickerProviderStateMixin {
  late final AnimationController _screenCtrl;
  late final Animation<Offset> _screenOffset;
  late final AnimationController _gridCtrl;

  final List<_Partner> _partners = [
    _Partner(asset: 'lib/images/kite.png', label: 'شركة الطائرة الورقية'),
    _Partner(asset: 'lib/images/nic.png', label: 'مركز المعلومات الوطني'),
    _Partner(asset: 'lib/images/egov.png', label: 'يسر'),
    _Partner(asset: 'lib/images/elm.png', label: 'عِلْم'),
    _Partner(asset: 'lib/images/tourism.png', label: 'وزارة السياحة'),
    _Partner(asset: 'lib/images/elmusafer.png', label: 'السـافـر'),
    // …add more partners here…
  ];

  @override
  void initState() {
    super.initState();
    // 1) Screen slide‑in
    _screenCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _screenOffset = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _screenCtrl, curve: Curves.easeOut));
    _screenCtrl.forward();

    // 2) Grid stagger animation
    _gridCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _screenCtrl.dispose();
    _gridCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _screenOffset,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'شركاء النجاح',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            itemCount: _partners.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, i) {
              final p = _partners[i];

              // stagger each tile by 0.1s
              final start = i * 0.1;
              final end = (start + 0.5).clamp(0.0, 1.0);
              final anim = CurvedAnimation(
                parent: _gridCtrl,
                curve: Interval(start, end, curve: Curves.easeOutBack),
              );

              return FadeTransition(
                opacity: anim,
                child: ScaleTransition(
                  scale: anim,
                  child: Material(
                    color: Colors.white,
                    elevation: 0, // remove shadow
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        // TODO: maybe link to partner site
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300, // subtle grey border
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Image.asset(
                                  p.asset,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              p.label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Partner {
  final String asset;
  final String label;
  _Partner({required this.asset, required this.label});
}
