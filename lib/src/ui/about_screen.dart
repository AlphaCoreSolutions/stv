// lib/src/ui/about_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen>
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
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.black87),
              onPressed: () => Navigator.pop(context),
            ),
          ],
          title: const Text(
            'من نحن',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Banner image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'lib/images/manwithphone.jpg',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              // Description text
              const Text(
                'مجموعة صدى الإعلامية (Sada Media Channels Group) هي '
                'شركة إعلامية متكاملة، تضم عدة منصات تشمل القنوات التلفزيونية '
                'والراديو والمحطات الإذاعية.\n\n'
                'صدى صوت ينبي بالإعلام الهادف.\n\n'
                'تسعى المجموعة إلى تقديم محتوى أصيل، مبتكر، وهادف، يواكب '
                'تطلعات المشاهدين، ويعكس هوية وطنية راسخة. وتعمل على '
                'إنتاج برامج إعلامية متنوعة، تُبث عبر نقاط التواصل '
                'الإعلامي المختلفة مع ضمان أعلى معايير الجودة والمهنية.',
                style: TextStyle(fontSize: 14, height: 1.6),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
