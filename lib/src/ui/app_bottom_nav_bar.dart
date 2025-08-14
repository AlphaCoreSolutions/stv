import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

typedef RouteTapCallback = void Function(String routeName);

class AppBottomNavBar extends StatelessWidget {
  final String currentRoute;
  final RouteTapCallback onItemTap;

  const AppBottomNavBar({
    Key? key,
    required this.currentRoute,
    required this.onItemTap,
  }) : super(key: key);

  static const _routes = ['/more', '/partners', '/news', '/podcast', '/home'];

  static final _icons = [
    Ionicons.apps_outline, // المزيد
    MdiIcons.accountGroupOutline, // شركاء النجاح
    Ionicons.sparkles_outline, // جديدنا
    Ionicons.mic_outline, // بودكاست
    Ionicons.home_outline, // الرئيسية
  ];

  static const _labels = [
    'المزيد',
    'شركاء النجاح',
    'جديدنا',
    'بودكاست',
    'الرئيسية',
  ];

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final currentIndex = _routes
        .indexOf(currentRoute)
        .clamp(0, _routes.length - 1);

    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth / _routes.length;
            return Stack(
              alignment: Alignment.bottomLeft,
              children: [
                // sliding pill indicator
                // Pill indicator above the icon, shorter from the sides
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOutCubic,
                  left: currentIndex * width + width * 0.25,
                  top: 0.3, // position above the icon
                  child: Container(
                    width: width * 0.5,
                    height: 1,
                    decoration: BoxDecoration(
                      color: primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                // the row of icons + labels
                Row(
                  children: List.generate(_routes.length, (i) {
                    final isSelected = i == currentIndex;
                    return SizedBox(
                      width: width,
                      child: InkWell(
                        onTap: () => onItemTap(_routes[i]),
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // icon with scale animation
                              TweenAnimationBuilder<double>(
                                tween: Tween(
                                  begin: isSelected ? 1 : 1,
                                  end: isSelected ? 1.3 : 1,
                                ),
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeOutBack,
                                builder: (context, scale, child) =>
                                    Transform.scale(
                                      scale: scale,
                                      child: Icon(
                                        _icons[i],
                                        color: isSelected
                                            ? primary
                                            : Colors.grey.shade600,
                                        size: 24,
                                      ),
                                    ),
                              ),
                              const SizedBox(height: 4),
                              // label with fade
                              AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                style: TextStyle(
                                  color: isSelected
                                      ? primary
                                      : Colors.grey.shade600,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  fontSize: 12,
                                ),
                                child: Text(_labels[i]),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
