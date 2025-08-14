// lib/src/ui/podcast_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/podcast_item.dart';
import 'podcast_audio_detail.dart';
import 'podcast_video_detail.dart';

class PodcastScreen extends StatefulWidget {
  const PodcastScreen({super.key});
  @override
  State<PodcastScreen> createState() => _PodcastScreenState();
}

class _PodcastScreenState extends State<PodcastScreen>
    with TickerProviderStateMixin {
  final List<String> tabs = ['بودكاست', 'مساحات إعلامية'];

  // Tab 0 uses PodcastItem, Tab 1 is just text:
  late final List<List<PodcastItem>> gridItems;
  final List<String> mediaSpaces = [
    'حوارات تقنية عن المستقبل',
    'ريادة أعمال ومال',
    'نقاش عميق',
    'تطوير الذات',
    'حديث المساء',
    'سوالف خفيفة',
    'ملخص الأسبوع',
  ];

  // controllers & animations
  late final AnimationController _entranceCtrl;
  late final Animation<Offset> _slideAnim;
  late final AnimationController _gridCtrl;

  int _currentTab = 0;

  @override
  void initState() {
    super.initState();

    // your existing dummy podcast items…
    gridItems = [
      [
        PodcastItem(
          asset: 'lib/images/manwithphone.jpg',
          title: 'عنوان البودكاست',
          type: PodcastType.audio,
          transcript: '...هذا هو نص البودكاست',
        ),
        PodcastItem(
          asset: 'lib/images/mic.jpg',
          title: 'أين المعنى في هذه الحياة',
          type: PodcastType.audio,
          transcript: '...هذا نص الحلقة',
        ),
        PodcastItem(
          asset: 'lib/images/mic2.jpg',
          title: 'عنوان البودكاست',
          type: PodcastType.video,
        ),
        PodcastItem(
          asset: 'lib/images/tablemic.jpg',
          title: 'عنوان البودكاست',
          type: PodcastType.video,
        ),
      ],
      // we won’t use gridItems[1] for spaces
      [],
    ];

    // 1) screen‑enter animation
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut));
    _entranceCtrl.forward();

    // 2) stagger animation for either grid or list
    _gridCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _gridCtrl.dispose();
    super.dispose();
  }

  void _onTabChanged(int i) {
    setState(() => _currentTab = i);
    _gridCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnim,
      child: Scaffold(
        appBar: AppBar(title: Text('بودكاست'), centerTitle: true, elevation: 0),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 16),

              // ─── Tab selector ──────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Directionality(
                  textDirection: TextDirection.rtl, // ← add this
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
                                  final text = tabs[i];
                                  final textStyle = TextStyle(
                                    fontSize: 14,
                                    fontWeight: selected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  );
                                  final textPainter = TextPainter(
                                    text: TextSpan(
                                      text: text,
                                      style: textStyle,
                                    ),
                                    textDirection: TextDirection.rtl,
                                    maxLines: 1,
                                  )..layout();
                                  final textWidth = textPainter.width;

                                  return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      AnimatedDefaultTextStyle(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        style: textStyle.copyWith(
                                          color: selected
                                              ? Colors.deepPurple
                                              : Colors.grey.shade600,
                                        ),
                                        child: Text(text),
                                      ),
                                      const SizedBox(height: 4),
                                      AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        height: 3,
                                        width: selected
                                            ? (textWidth - 4).clamp(
                                                0.0,
                                                double.infinity,
                                              )
                                            : 0,
                                        decoration: BoxDecoration(
                                          color: Colors.deepPurple,
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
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
              ),

              const SizedBox(height: 16),

              // ─── Content area ──────────────────────────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _currentTab == 0
                      ? _buildPodcastGrid()
                      : _buildMediaSpacesList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPodcastGrid() {
    return GridView.builder(
      itemCount: gridItems[0].length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        // make each tile taller than it is wide:
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, idx) {
        final item = gridItems[0][idx];
        final start = idx * 0.1;
        final end = (start + 0.3).clamp(0.0, 1.0);
        final anim = CurvedAnimation(
          parent: _gridCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        );

        return FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(anim),
            child: GestureDetector(
              onTap: () {
                if (item.type == PodcastType.audio) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PodcastAudioDetailScreen(item: item),
                    ),
                  );
                } else {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PodcastVideoDetailScreen(item: item),
                    ),
                  );
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Expanded will fill all the available vertical space
                  Expanded(
                    child: Hero(
                      tag: item.asset,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(item.asset, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMediaSpacesList() {
    return ListView.separated(
      itemCount: mediaSpaces.length,
      separatorBuilder: (_, __) =>
          Divider(color: Colors.grey.shade300, height: 1),
      itemBuilder: (context, i) {
        final text = mediaSpaces[i];
        final start = i * 0.1;
        final end = (start + 0.3).clamp(0.0, 1.0);
        final anim = CurvedAnimation(
          parent: _gridCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        );

        return FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(anim),
            child: ListTile(
              title: Text(
                text,
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 14),
              ),
              trailing: FaIcon(
                FontAwesomeIcons.xTwitter, // ← the “X” logo
                size: 20,
                color: Colors.grey.shade600,
              ),
              onTap: () {
                // TODO: subscribe/unsubscribe
              },
            ),
          ),
        );
      },
    );
  }
}
