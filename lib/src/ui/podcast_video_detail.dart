// lib/src/ui/podcast_video_detail.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import '../models/podcast_item.dart';

class PodcastVideoDetailScreen extends StatefulWidget {
  final PodcastItem item;
  const PodcastVideoDetailScreen({required this.item, super.key});

  @override
  State<PodcastVideoDetailScreen> createState() =>
      _PodcastVideoDetailScreenState();
}

class _PodcastVideoDetailScreenState extends State<PodcastVideoDetailScreen>
    with TickerProviderStateMixin {
  bool _isPlaying = false;
  bool _isFullScreen = false;
  bool _showControls = true;
  Timer? _hideTimer;

  void _togglePlay() {
    if (!_isFullScreen) {
      setState(() {
        _isFullScreen = true;
        _isPlaying = true;
        _resetHideTimer();
      });
    } else {
      setState(() => _isPlaying = !_isPlaying);
      _resetHideTimer();
    }
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls)
      _resetHideTimer();
    else
      _hideTimer?.cancel();
  }

  void _resetHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 2), () {
      setState(() => _showControls = false);
    });
  }

  Future<bool> _onWillPop() async {
    if (_isFullScreen) {
      setState(() {
        _isFullScreen = false;
        _showControls = true;
        _hideTimer?.cancel();
      });
      return false;
    }
    return true;
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: _isFullScreen
            ? _buildFullScreenView(key: const ValueKey('full'))
            : _buildDescriptionView(key: const ValueKey('desc')),
      ),
    );
  }

  Widget _buildDescriptionView({required Key key}) {
    return Scaffold(
      key: key,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Ionicons.share_outline, color: Colors.black87),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.black87),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        centerTitle: true,
        title: Text(
          widget.item.title,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: _togglePlay,
              child: Hero(
                tag: widget.item.asset,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    widget.item.asset,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _togglePlay,
              icon: const Icon(Icons.play_arrow, color: Colors.white),
              label: const Text(
                'تشغيل 1:30',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),

            // ← new label under the play button
            const SizedBox(height: 8),
            const Text(
              '...نص البودكاست',
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),
            Text(
              widget.item.transcript,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullScreenView({required Key key}) {
    return Scaffold(
      key: key,
      backgroundColor: Colors.black,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _toggleControls,
          child: Stack(
            children: [
              Positioned.fill(
                child: Hero(
                  tag: widget.item.asset,
                  child: Image.asset(widget.item.asset, fit: BoxFit.cover),
                ),
              ),

              // slide+fade AppBar
              AnimatedSlide(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                offset: _showControls ? Offset.zero : const Offset(0, -1),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _showControls ? 1 : 0,
                  child: AppBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    leading: IconButton(
                      icon: const Icon(
                        Ionicons.share_outline,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),
                    actions: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                        onPressed: () => _onWillPop().then((canPop) {
                          if (canPop) Navigator.of(context).pop();
                        }),
                      ),
                    ],
                  ),
                ),
              ),

              // center play icon when paused
              if (_showControls && !_isPlaying)
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(16),
                    child: const Icon(
                      Icons.play_arrow,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ),

              // slide+fade bottom button
              Positioned(
                bottom: 32,
                left: 0,
                right: 0,
                child: AnimatedSlide(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  offset: _showControls ? Offset.zero : const Offset(0, 1),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: _showControls ? 1 : 0,
                    child: Center(
                      child: ElevatedButton.icon(
                        onPressed: _togglePlay,
                        icon: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.black,
                        ),
                        label: Text(
                          '${_isPlaying ? 'إيقاف' : 'تشغيل'} 1:30',
                          style: const TextStyle(color: Colors.black),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
