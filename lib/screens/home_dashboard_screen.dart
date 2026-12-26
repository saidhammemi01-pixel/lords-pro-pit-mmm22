import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../data/monsters_data.dart';
import '../data/progression_data.dart';
import '../data/troops_data.dart';
import '../widgets/common_widgets.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(state.isArabic);
    final totalSteps = ProgressionData.totalSteps;
    final doneSteps = state.completedStepIds.length;
    final progress = totalSteps == 0 ? 0.0 : doneSteps / totalSteps;
    final speedupTotal =
        state.totalSpeedupDuration(TroopsData.speedupDurationIndex);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        // Hero Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF282012),
                Color(0xFF171E2E),
                Color(0xFF121928),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.shield_rounded,
                          size: 13,
                          color: AppColors.gold,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          s.welcomeBadge,
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                s.heroTitle,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.heroSubtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.gold),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.progressOverview,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '$doneSteps / $totalSteps (${(progress * 100).round()}%)',
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Quick Stats Row
        Row(
          children: [
            Expanded(
              child: StatBadge(
                label: s.savedSpeedups,
                value: Formatters.duration(
                  speedupTotal,
                  isArabic: state.isArabic,
                ),
                color: AppColors.magic,
                icon: Icons.bolt_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatBadge(
                label: s.monstersTracked,
                value: '${MonstersData.allMonsters.length}',
                color: AppColors.physical,
                icon: Icons.pets_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Core tools cards
        SectionHeader(title: s.quickTools),
        const SizedBox(height: 12),
        _FeatureCard(
          icon: Icons.groups_rounded,
          accent: AppColors.gold,
          title: s.tr('حاسبة تدريب الجنود والموارد', 'Troop Training Calculator'),
          subtitle: s.tr(
            'احسب القمح والحجر والخشب والخام والذهب والقوة والوقت الفعلي لجنود T1 إلى T4.',
            'Compute exact resources, gold, might, and real training timers for T1–T4 troops.',
          ),
          onTap: () {
            state.setCalculatorSubTab(0);
            state.setActiveTab(1);
          },
        ),
        const SizedBox(height: 10),
        _FeatureCard(
          icon: Icons.fast_forward_rounded,
          accent: AppColors.magic,
          title: s.tr('حاسبة التسريعات والمقارنة', 'Speedup Inventory Calculator'),
          subtitle: s.tr(
            'أدخل تسريعاتك من 1 دقيقة حتى 30 يوماً واعرف هل تكفي لهدفك أم لا.',
            'Track all speedups (1m–30d) and compare against any build, research, or troop timer.',
          ),
          onTap: () {
            state.setCalculatorSubTab(1);
            state.setActiveTab(1);
          },
        ),
        const SizedBox(height: 10),
        _FeatureCard(
          icon: Icons.whatshot_rounded,
          accent: AppColors.physical,
          title: s.tr('دليل صيد الوحوش والأبطال (24 وحش)', 'Monster Hunt & Hero Guide (24)'),
          subtitle: s.tr(
            'أفضل تشكيلة مجانية F2P ومدفوعة P2P لكل وحش مع نوع الضرر (جسدي أو سحري).',
            'Best F2P & P2P 5-hero squads with Physical vs Magic weakness and battle tips.',
          ),
          onTap: () => state.setActiveTab(2),
        ),
        const SizedBox(height: 10),
        _FeatureCard(
          icon: Icons.account_tree_rounded,
          accent: AppColors.success,
          title: s.tr('دليل المباني والأبحاث حتى T4', 'Buildings & Research Roadmap'),
          subtitle: s.tr(
            'قائمة مهام تفاعلية تُحفظ تلقائياً + متطلبات الأكاديمية 25 وجنود T4 الكاملة.',
            'Interactive checklist saved on device + full Academy 25 & T4 unlock guide.',
          ),
          onTap: () => state.setActiveTab(3),
        ),
        const SizedBox(height: 22),

        // Quick Golden Tips
        SectionHeader(title: s.quickTipsTitle),
        const SizedBox(height: 12),
        _TipCard(
          icon: Icons.auto_awesome_rounded,
          color: AppColors.gold,
          text: s.tr(
            'اضرب نفس الوحش بشكل متتالي لزيادة مكافأة الضرر المتكرر وتقليل الطاقة المستهلكة.',
            'Attack the exact same monster consecutively to stack the Consecutive Hit DMG boost.',
          ),
        ),
        const SizedBox(height: 8),
        _TipCard(
          icon: Icons.science_rounded,
          color: AppColors.magic,
          text: s.tr(
            'ارفع بطل المحتال (Trickster) للون الذهبي أولاً للحصول على +25% سرعة أبحاث مجانية.',
            'Gold Trickster first for a permanent +25% Research Speed boost and faster energy.',
          ),
        ),
        const SizedBox(height: 8),
        _TipCard(
          icon: Icons.security_rounded,
          color: AppColors.success,
          text: s.tr(
            'لا تنفق تسريعاتك بكثرة قبل فعاليات الجحيم (Watcher) لتحصل على ميداليات الحارس.',
            'Save big speedups for Watcher Hell Events to earn rare Watcher hero medals.',
          ),
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withValues(alpha: 0.3)),
                ),
                child: Icon(icon, color: accent, size: 23),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
