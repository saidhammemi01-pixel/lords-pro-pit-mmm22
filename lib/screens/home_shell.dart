import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/mariem_animated_footer.dart';
import 'calculator_screen.dart';
import 'home_dashboard_screen.dart';
import 'monsters_screen.dart';
import 'progression_guide_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(state.isArabic);
    final screens = [
      HomeDashboardScreen(state: state),
      CalculatorScreen(state: state),
      MonstersScreen(state: state),
      ProgressionGuideScreen(state: state),
    ];

    final pageSubtitle = switch (state.activeTabIndex) {
      1 => s.navCalculator,
      2 => s.navMonsters,
      3 => s.navGuide,
      _ => s.appTagline,
    };

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 62,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.gold, AppColors.goldDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.shield_rounded,
                color: Color(0xFF1A1305),
                size: 21,
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    s.appName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                  Text(
                    pageSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 14),
            child: LanguageTogglePill(
              label: s.langButtonLabel,
              onTap: state.toggleLanguage,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: state.activeTabIndex,
              children: screens,
            ),
          ),
          // Animated account signature banner right at the bottom
          MariemAnimatedFooter(isArabic: state.isArabic),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.border, width: 0.8),
          ),
        ),
        child: NavigationBar(
          selectedIndex: state.activeTabIndex,
          onDestinationSelected: state.setActiveTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: s.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.calculate_outlined),
              selectedIcon: const Icon(Icons.calculate_rounded),
              label: s.navCalculator,
            ),
            NavigationDestination(
              icon: const Icon(Icons.pets_outlined),
              selectedIcon: const Icon(Icons.pets_rounded),
              label: s.navMonsters,
            ),
            NavigationDestination(
              icon: const Icon(Icons.account_tree_outlined),
              selectedIcon: const Icon(Icons.account_tree_rounded),
              label: s.navGuide,
            ),
          ],
        ),
      ),
    );
  }
}
