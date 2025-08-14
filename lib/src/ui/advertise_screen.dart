// lib/src/ui/advertise_screen.dart
import 'package:flutter/material.dart';
//import 'package:share_plus/share_plus.dart';
//import 'package:in_app_review/in_app_review.dart';
import 'app_bottom_nav_bar.dart';

class AdvertiseScreen extends StatefulWidget {
  const AdvertiseScreen({super.key});
  @override
  State<AdvertiseScreen> createState() => _AdvertiseScreenState();
}

class _AdvertiseScreenState extends State<AdvertiseScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  //final InAppReview _inAppReview = InAppReview.instance;

  // Text controllers
  final _companyCtrl = TextEditingController();
  final _tradeCtrl = TextEditingController();
  final _taxCtrl = TextEditingController();
  final _activityCtrl = TextEditingController();
  final _responsibleCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  // Channels list:
  final List<String> _allChannels = [
    'صدى الإعلامية',
    'صدى الملاعب',
    'صدى الصحة',
    'صدى الإقتصادية',
    'سمر',
  ];
  final Set<String> _selectedChannels = {};

  @override
  void dispose() {
    for (final c in [
      _companyCtrl,
      _tradeCtrl,
      _taxCtrl,
      _activityCtrl,
      _responsibleCtrl,
      _phoneCtrl,
      _descCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _onSubmit() async {
    // first validate channels
    if (_selectedChannels.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك اختر قناة واحدة على الأقل')),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    // TOAST
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'شكراً',
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) => const _ThankYouPopup(),
      transitionBuilder: (_, anim, __, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: anim, curve: Curves.elasticOut),
          child: FadeTransition(opacity: anim, child: child),
        );
      },
    );
  }

  InputDecoration _buildDec({
    required String hint,
    required IconData icon,
    bool alignTop = false,
  }) {
    return InputDecoration(
      hintText: hint,
      hintTextDirection: TextDirection.rtl,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      // icon at top-right if alignTop
      suffixIcon: Padding(
        padding: EdgeInsets.only(top: alignTop ? 12 : 0, right: 0),
        child: Icon(icon, color: Colors.grey.shade600),
      ),
      suffixIconConstraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      border: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(8),
      ),
      hintStyle: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.0),
      floatingLabelBehavior: FloatingLabelBehavior.never,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'للإعلان',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text(
                    'للإعلان على قنوات مجموعة صدى الإعلامية يرجى تعبئة النموذج أدناه، '
                    'وسيتواصل معك فريقنا المختص بعد مراجعة طلبك.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 24),

                  const SizedBox(height: 24),

                  // Company Name
                  TextFormField(
                    controller: _companyCtrl,
                    decoration: _buildDec(
                      hint: 'اسم الشركة *',
                      icon: Icons.business,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Trade Reg.
                  TextFormField(
                    controller: _tradeCtrl,
                    decoration: _buildDec(
                      hint: 'السجل التجاري (الرقم الموحد) *',
                      icon: Icons.confirmation_number,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Tax ID
                  TextFormField(
                    controller: _taxCtrl,
                    decoration: _buildDec(
                      hint: 'الرقم الضريبي *',
                      icon: Icons.percent,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Activity
                  TextFormField(
                    controller: _activityCtrl,
                    decoration: _buildDec(
                      hint: 'نشاط الشركة *',
                      icon: Icons.work_outline,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Responsible
                  TextFormField(
                    controller: _responsibleCtrl,
                    decoration: _buildDec(
                      hint: 'اسم المسؤول *',
                      icon: Icons.person_outline,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Phone
                  TextFormField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: _buildDec(
                      hint: 'رقم جوال المسؤول *',
                      icon: Icons.phone_android,
                    ),
                    validator: (v) =>
                        v!.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
                  ),
                  const SizedBox(height: 16),

                  // Description (multi‑line, icon aligned top‑right)
                  TextFormField(
                    controller: _descCtrl,
                    maxLines: 4,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: _buildDec(
                      hint: 'وصف تقريبي للإعلان',
                      icon: Icons.note_alt_outlined,
                      alignTop: true,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // — Channels multi‑select field —
                  Align(
                    alignment: Alignment.centerRight,
                    child: const Text(
                      'القنوات المهتمة بها (مجموعة صدى) *',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: Colors.grey.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        children: _allChannels.map((ch) {
                          return CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.trailing,
                            title: Text(ch, textAlign: TextAlign.right),
                            value: _selectedChannels.contains(ch),
                            onChanged: (on) {
                              setState(() {
                                if (on == true)
                                  _selectedChannels.add(ch);
                                else
                                  _selectedChannels.remove(ch);
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _onSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'إرسال',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentRoute: '/advertise',
        onItemTap: (route) => Navigator.pushReplacementNamed(context, route),
      ),
    );
  }
}

/// Popup shown on successful submit
class _ThankYouPopup extends StatelessWidget {
  const _ThankYouPopup();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Material(
      color: Colors.black54,
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'شكراً لطلب الإعلان معنا!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'سيتواصل فريقنا بمراجعة التفاصيل والتواصل معك قريباً عبر وسائل الاتصال التي زودتنا بها.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // dismiss popup
                    Navigator.of(context).pushReplacementNamed('/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'العودة للرئيسية',
                    style: TextStyle(fontSize: 16, color: Colors.white),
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
