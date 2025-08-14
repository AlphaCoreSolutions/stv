// lib/src/models/podcast_item.dart
enum PodcastType { audio, video }

class PodcastItem {
  final String asset;        // path to image
  final String title;        // under‑image caption
  final PodcastType type;    // audio vs. video
  final String transcript;   // long text for audio details

  PodcastItem({
    required this.asset,
    required this.title,
    required this.type,
    this.transcript = '',
  });
}
