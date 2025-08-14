// lib/src/ui/home_screen.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  // --- data sources (replace with your real asset paths) ---
  final List<String> banners = [
    'lib/images/saudi2034.jpg',
    'lib/images/talent.png',
  ];
  final List<String> tabs = ['القنوات العالمية', 'القنوات الخليجية', 'TV صدى'];
  final List<List<String>> gridItems = [
    // for "القنوات العالمية"
    [
      'lib/images/algeria.png',
      'lib/images/egypt.png',
      'lib/images/iraq.png',
      'lib/images/jordan.png',
      'lib/images/palestine.png',
      'lib/images/lebanon.png',
      'lib/images/morocco.png',
      'lib/images/tunisia.png',
      'lib/images/libya.png',
      'lib/images/oman.png',
    ],
    // for "القنوات الخليجية"
    [
      'lib/images/saudiarabia.png',
      'lib/images/qatar.png',
      'lib/images/bahrain.png',
      'lib/images/kuwait.png',
      'lib/images/qatar.png',
      'lib/images/uae.png',
    ],
    // for "صدى TV"
    [
      'lib/images/sadastv.png',
      'lib/images/sada1.png',
      'lib/images/sada2.png',
      'lib/images/sada3.png',
      'lib/images/sada4.png',
      'lib/images/sada5.png',
      'lib/images/sour.png',
    ],
  ];

  // --- controllers & state ---
  late final PageController _pageController;
  late final AnimationController _gridAnimationController;
  late final AnimationController _entranceController;
  late final Animation<Offset> _slideAnimation;
  late final Timer _bannerTimer;

  int _currentBanner = 0;
  int _currentTab = 2;

  @override
  void initState() {
    super.initState();

    // Carousel with center‑page focus
    _pageController = PageController(viewportFraction: 0.75)
      ..addListener(() {
        final page = _pageController.page?.round() ?? 0;
        if (page != _currentBanner) {
          setState(() => _currentBanner = page);
        }
      });

    // Auto‑advance every 5 seconds:
    _bannerTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_pageController.hasClients) return;
      final currentPage = (_pageController.page ?? _currentBanner).round();
      final nextPage = (currentPage + 1) % banners.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });

    // Entrance animation
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
          CurvedAnimation(parent: _entranceController, curve: Curves.easeOut),
        );
    _entranceController.forward();

    // Grid animation
    _gridAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _bannerTimer.cancel();
    _pageController.dispose();
    _entranceController.dispose();
    _gridAnimationController.dispose();
    super.dispose();
  }

  void _onTabChanged(int i) {
    setState(() => _currentTab = i);
    _gridAnimationController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          title: const Text(
            'مجموعة صدى الإعلامية',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          ),
        ),

        body: Column(
          children: [
            const SizedBox(height: 16),

            // 1. Carousel
            CarouselSlider.builder(
              itemCount: banners.length,
              itemBuilder: (context, index, realIndex) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: _buildBannerItem(index),
                );
              },
              options: CarouselOptions(
                height: 200,
                viewportFraction: 0.8,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                autoPlayAnimationDuration: const Duration(milliseconds: 500),
                autoPlayCurve: Curves.easeInOut,
                onPageChanged: (index, reason) {
                  setState(() => _currentBanner = index);
                },
              ),
            ),
            const SizedBox(height: 16),

            // 2. Tab selector
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(tabs.length, (i) {
                  final selected = i == _currentTab;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _onTabChanged(i),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              // Measure text width
                              final text = tabs[i];
                              final textStyle = TextStyle(
                                fontSize: 14,
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: selected
                                    ? Colors.deepPurple
                                    : Colors.grey.shade600,
                              );
                              final textPainter = TextPainter(
                                text: TextSpan(text: text, style: textStyle),
                                textDirection: TextDirection.rtl,
                                maxLines: 1,
                              )..layout();
                              final pillWidth = selected
                                  ? (textPainter.width - 4).clamp(
                                      0.0,
                                      double.infinity,
                                    )
                                  : 0.0;

                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    transitionBuilder: (c, anim) =>
                                        FadeTransition(opacity: anim, child: c),
                                    child: Text(
                                      tabs[i],
                                      key: ValueKey<bool>(selected),
                                      style: textStyle,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    height: 3,
                                    width: pillWidth,
                                    decoration: BoxDecoration(
                                      color: Colors.deepPurple,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),

            // 3. Grid of logos
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: GridView.builder(
                    itemCount: gridItems[_currentTab].length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1,
                        ),
                    // Remove reverse:true, let Directionality handle RTL
                    itemBuilder: (context, idx) {
                      final asset = gridItems[_currentTab][idx];

                      final start = idx * 0.1;
                      final end = (start + 0.3).clamp(0.0, 1.0);
                      final animation = CurvedAnimation(
                        parent: _gridAnimationController,
                        curve: Interval(start, end, curve: Curves.easeOut),
                      );

                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.2),
                            end: Offset.zero,
                          ).animate(animation),
                          child: GestureDetector(
                            onTap: () {
                              // TODO: navigate to channel link
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Image.asset(asset, fit: BoxFit.contain),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds one of the carousel banners, scaling it up when it's
  /// the center page.
  Widget _buildBannerItem(int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double scale = 1.0;
        if (_pageController.hasClients &&
            _pageController.position.hasContentDimensions) {
          final diff = (_pageController.page! - index).abs();
          scale = (1 - diff * 0.3).clamp(0.8, 1.0);
        }
        return Center(
          child: SizedBox(height: 200 * scale, child: child),
        );
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              banners[index],
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          const SizedBox(width: 20),
          Positioned(
            bottom: 16,
            left: 16,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                elevation: 0,
              ),
              child: const Text(
                'شاركنا رأيك',
                style: TextStyle(color: Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
