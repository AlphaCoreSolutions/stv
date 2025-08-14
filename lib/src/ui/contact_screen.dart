// lib/src/ui/contact_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});
  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceCtrl;
  late final Animation<Offset> _slideAnim;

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
              'تواصل معنا',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Description
                const Text(
                  'مجموعة صدى الإعلامية (Sada Media Channels Group) هي '
                  'شركة إعلامية متكاملة، تضم عدة منصات تشمل القنوات التلفزيونية '
                  'والراديو والمحطات الإذاعية.\n\n'
                  'صدى صوت ينبي بالإعلام الهادف.',
                  style: TextStyle(fontSize: 14, height: 1.6),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),

                // Contact lines (icon on right, text on left)
                _ContactLine(icon: Icons.phone, label: '+966538551515'),
                const SizedBox(height: 12),
                _ContactLine(icon: Icons.phone, label: '+966538551515'),
                const SizedBox(height: 12),
                _ContactLine(icon: Icons.language, label: 'web'),
                const SizedBox(height: 12),
                _ContactLine(icon: Icons.email, label: 'email'),
                const SizedBox(height: 24),

                // Social media header
                Center(
                  child: const Text(
                    'منصات التواصل الاجتماعي الرسمية',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 12),

                // Social icons row (RTL will reverse order automatically)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIcon(
                      icon: FontAwesomeIcons.facebook,
                      onTap: () =>
                          launchUrlString('https://facebook.com/YourPage'),
                    ),
                    const SizedBox(width: 12),
                    SocialIcon(
                      icon: FontAwesomeIcons.twitter, // “X” icon
                      onTap: () =>
                          launchUrlString('https://twitter.com/YourHandle'),
                    ),
                    const SizedBox(width: 12),
                    SocialIcon(
                      icon: FontAwesomeIcons.instagram,
                      onTap: () =>
                          launchUrlString('https://instagram.com/YourProfile'),
                    ),
                    const SizedBox(width: 12),
                    SocialIcon(
                      icon: FontAwesomeIcons.snapchat,
                      onTap: () =>
                          launchUrlString('https://snapchat.com/add/YourUser'),
                    ),
                    const SizedBox(width: 12),
                    SocialIcon(
                      icon: FontAwesomeIcons.tiktok,
                      onTap: () =>
                          launchUrlString('https://tiktok.com/@YourUser'),
                    ),
                    const SizedBox(width: 12),
                    SocialIcon(
                      icon: FontAwesomeIcons.youtube,
                      onTap: () =>
                          launchUrlString('https://youtube.com/YourChannel'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A reusable row for icon (on right) + label (on left)
class _ContactLine extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ContactLine({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      // In RTL, children are placed right→left
      children: [
        Icon(icon, color: Colors.grey.shade700),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 14),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}

/// A tappable social icon that scales on press.
class SocialIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const SocialIcon({Key? key, required this.icon, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 24,
      splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
      highlightShape: BoxShape.circle,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 1.0),
        duration: const Duration(milliseconds: 200),
        builder: (context, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: FaIcon(icon, size: 32, color: Colors.grey.shade700),
      ),
    );
  }
}
