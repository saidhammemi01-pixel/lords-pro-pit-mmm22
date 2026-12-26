import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/progression_data.dart';
import '../models/game_models.dart';
import '../widgets/common_widgets.dart';

class ProgressionGuideScreen extends StatefulWidget {
  const ProgressionGuideScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ProgressionGuideScreen> createState() => _ProgressionGuideScreenState();
}

class _ProgressionGuideScreenState extends State<ProgressionGuideScreen> {
  int _subTab = 0; // 0 = roadmap checklist, 1 = research & T4 requirements

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(widget.state.isArabic);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _GuideTab(
                    label: s.guideTabRoadmap,
                    icon: Icons.checklist_rounded,
                    selected: _subTab == 0,
                    onTap: () => setState(() => _subTab = 0),
                  ),
                ),
                Expanded(
                  child: _GuideTab(
                    label: s.guideTabResearch,
                    icon: Icons.science_rounded,
                    selected: _subTab == 1,
                    onTap: () => setState(() => _subTab = 1),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: _subTab == 0
              ? _RoadmapTab(state: widget.state)
              : _ResearchAndT4Tab(isArabic: widget.state.isArabic),
        ),
      ],
    );
  }
}

class _GuideTab extends StatelessWidget {
  const _GuideTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.goldSoft : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: selected
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.45),
                  ),
                )
              : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 17,
                color: selected ? AppColors.gold : AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: selected ? AppColors.gold : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoadmapTab extends StatelessWidget {
  const _RoadmapTab({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(state.isArabic);
    final total = ProgressionData.totalSteps;
    final done = state.completedStepIds.length;
    final ratio = total == 0 ? 0.0 : done / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Overall Progress Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.progressOverview,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '$done / $total ${s.stepsCompleted}',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: done > 0 ? state.resetChecklist : null,
                    icon: const Icon(Icons.restart_alt_rounded, size: 18),
                    label: Text(s.resetProgress),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: ratio,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.success),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        for (final stage in ProgressionData.stages) ...[
          _StageSection(stage: stage, state: state),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class _StageSection extends StatelessWidget {
  const _StageSection({required this.stage, required this.state});

  final GuideStage stage;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final stageDone =
        stage.steps.where((st) => state.isStepCompleted(st.id)).length;
    final complete = stageDone == stage.steps.length;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: complete
              ? AppColors.success.withValues(alpha: 0.45)
              : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: complete ? AppColors.successSoft : AppColors.goldSoft,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  state.isArabic ? stage.badgeAr : stage.badgeEn,
                  style: TextStyle(
                    color: complete ? AppColors.success : AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  state.isArabic ? stage.titleAr : stage.titleEn,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '$stageDone/${stage.steps.length}',
                style: TextStyle(
                  color: complete ? AppColors.success : AppColors.textMuted,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final step in stage.steps) ...[
            _ChecklistTile(
              step: step,
              checked: state.isStepCompleted(step.id),
              isArabic: state.isArabic,
              onToggle: () => state.toggleStep(step.id),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({
    required this.step,
    required this.checked,
    required this.isArabic,
    required this.onToggle,
  });

  final GuideStep step;
  final bool checked;
  final bool isArabic;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 22,
              height: 22,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: checked ? AppColors.success : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: checked ? AppColors.success : AppColors.textMuted,
                  width: 1.6,
                ),
              ),
              child: checked
                  ? const Icon(Icons.check_rounded, size: 15, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? step.titleAr : step.titleEn,
                    style: TextStyle(
                      color: checked
                          ? AppColors.textMuted
                          : AppColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isArabic ? step.detailAr : step.detailEn,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResearchAndT4Tab extends StatelessWidget {
  const _ResearchAndT4Tab({required this.isArabic});

  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(isArabic);

    final reqItems = [
      (
        ar: 'قاعة القتال 25',
        en: 'Battle Hall Lv25',
        val: isArabic ? '20,000 كتاب حرب' : '20,000 War Tomes',
        color: AppColors.physical,
        icon: Icons.menu_book_rounded,
      ),
      (
        ar: 'السجن 25',
        en: 'Prison Lv25',
        val: isArabic ? '20,000 أصفاد فولاذية' : '20,000 Steel Cuffs',
        color: AppColors.magic,
        icon: Icons.lock_rounded,
      ),
      (
        ar: 'المذبح 25',
        en: 'Altar Lv25',
        val: isArabic ? '20,000 بلورة روح' : '20,000 Soul Crystals',
        color: AppColors.purple,
        icon: Icons.auto_awesome_rounded,
      ),
      (
        ar: 'مطارق ذهبية',
        en: 'Gold Hammers',
        val: isArabic ? '18+ مطرقة (كل مبنى 25)' : '18+ (one per Lv25)',
        color: AppColors.gold,
        icon: Icons.hardware_rounded,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SectionHeader(title: s.t4RequirementsTitle),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [Color(0xFF231D13), AppColors.surface],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final req in reqItems) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: req.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(req.icon, size: 18, color: req.color),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          isArabic ? req.ar : req.en,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        req.val,
                        style: TextStyle(
                          color: req.color,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 8),
              Text(
                s.tr(
                  'كما يتطلب فتح جنود T4 إكمال الأكاديمية 25، وشجرة الاقتصاد إلى Lv10 (ما عدا حصاد الجواهر)، وشجرة الجيش إلى Lv10.',
                  'T4 also requires Academy Lv25, Economy tree Lv10 (except Gem Harvesting), and Military tree Lv10.',
                ),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        SectionHeader(title: s.researchPriorityTitle),
        const SizedBox(height: 12),
        for (final item in ProgressionData.researchPriorities) ...[
          _ResearchPriorityCard(item: item, isArabic: isArabic),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _ResearchPriorityCard extends StatelessWidget {
  const _ResearchPriorityCard({required this.item, required this.isArabic});

  final ResearchPriorityItem item;
  final bool isArabic;

  Color _badgeColor(int rank) => switch (rank) {
        1 => AppColors.success,
        2 || 3 => AppColors.gold,
        4 => AppColors.magic,
        5 => AppColors.purple,
        _ => AppColors.textMuted,
      };

  @override
  Widget build(BuildContext context) {
    final badgeColor = _badgeColor(item.rank);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${item.rank}',
              style: TextStyle(
                color: badgeColor,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        isArabic ? item.treeAr : item.treeEn,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isArabic ? item.priorityAr : item.priorityEn,
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  isArabic ? item.reasonAr : item.reasonEn,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
