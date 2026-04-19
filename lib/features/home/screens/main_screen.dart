import 'package:flutter/material.dart';
import '../../home/screens/home_screen.dart';
import '../../diary/screens/diary_screen.dart';
import '../../therapy/screens/therapy_screen.dart';
import '../../growth/screens/growth_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

/// Global key so sibling widgets (e.g. HomeScreen cards) can switch tabs.
final mainScreenKey = GlobalKey<MainScreenState>();

class MainScreen extends StatefulWidget {
  MainScreen({Key? key}) : super(key: key ?? mainScreenKey);

  static void switchTab(int index) {
    mainScreenKey.currentState?.setTab(index);
  }

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    DiaryScreen(),
    TherapyScreen(),
    GrowthScreen(),
    ProfileScreen(),
  ];

  void setTab(int index) {
    if (index >= 0 && index < _screens.length) {
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: _MindbloomBottomNav(
        selectedIndex: _selectedIndex,
        onTap: setTab,
      ),
    );
  }
}

// ── Labels + icons ──────────────────────────────────────────────────────────
const _navLabels = ['Home', 'Dairy', 'Therapy', 'Growth', 'Profile'];
const _navIcons = [
  Icons.home_rounded,
  Icons.calendar_month_rounded,
  Icons.self_improvement, // center
  Icons.bar_chart_rounded,
  Icons.person_rounded,
];

class _MindbloomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _MindbloomBottomNav({
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      // outer white background so the rounded pill floats above screen edge
      color: Colors.transparent,
      padding: EdgeInsets.fromLTRB(16, 0, 16, bottomPadding + 12),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          // grey-blue pill matching the design
          color: const Color(0xFFB0BEC5).withOpacity(0.45),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (i) {
            final isCenter = i == 2;
            final isSelected = selectedIndex == i;

            if (isCenter) {
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 64,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.primary.withOpacity(0.85),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(
                          _navIcons[i],
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _navLabels[i],
                        style: AppTextStyles.navLabel.copyWith(
                          color: isSelected
                              ? AppColors.primary
                              : const Color(0xFF546E7A),
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 60,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _navIcons[i],
                      color: isSelected
                          ? AppColors.primary
                          : const Color(0xFF546E7A),
                      size: 22,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _navLabels[i],
                      style: AppTextStyles.navLabel.copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : const Color(0xFF546E7A),
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
