// lib/src/ui/podcast_audio_detail.dart
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import '../models/podcast_item.dart';

class PodcastAudioDetailScreen extends StatefulWidget {
  final PodcastItem item;
  const PodcastAudioDetailScreen({required this.item, super.key});

  @override
  State<PodcastAudioDetailScreen> createState() =>
      _PodcastAudioDetailScreenState();
}

class _PodcastAudioDetailScreenState extends State<PodcastAudioDetailScreen> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            // Hero’d image
            Hero(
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
            const SizedBox(height: 16),

            // Play / Pause button
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                color: _isPlaying ? Colors.grey : Colors.deepPurple,
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton.icon(
                onPressed: () => setState(() => _isPlaying = !_isPlaying),
                icon: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  color: _isPlaying ? Colors.black : Colors.white,
                ),
                label: Text(
                  '${_isPlaying ? 'إيقاف' : 'تشغيل'} 1:30',
                  style: TextStyle(
                    color: _isPlaying ? Colors.black : Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Transcript / description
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
}
