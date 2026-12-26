import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/monsters_data.dart';
import '../models/game_models.dart';

class MonstersScreen extends StatefulWidget {
  const MonstersScreen({super.key, required this.state});

  final AppState state;

  @override
  State<MonstersScreen> createState() => _MonstersScreenState();
}

class _MonstersScreenState extends State<MonstersScreen> {
  final _searchCtrl = TextEditingController();
  int _viewMode = 0; // 0 = monsters list, 1 = hero priority
  DamageType? _damageFilter; // null = all
  bool _showP2p = false;
  String? _expandedMonsterId;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(widget.state.isArabic);
    final query = _searchCtrl.text.trim().toLowerCase();

    final filtered = MonstersData.allMonsters.where((m) {
      if (_damageFilter != null && m.weakTo != _damageFilter) {
        return false;
      }
      if (query.isEmpty) return true;
      final inName = m.nameEn.toLowerCase().contains(query) ||
          m.nameAr.toLowerCase().contains(query);
      if (inName) return true;
      final inF2p = m.f2pLineup.any(
        (h) =>
            h.en.toLowerCase().contains(query) ||
            h.ar.toLowerCase().contains(query),
      );
      final inP2p = m.p2pLineup.any(
        (h) =>
            h.en.toLowerCase().contains(query) ||
            h.ar.toLowerCase().contains(query),
      );
      return inF2p || inP2p;
    }).toList();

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
                  child: _ModeTab(
                    label: s.monsterViewList,
                    icon: Icons.pets_rounded,
                    selected: _viewMode == 0,
                    onTap: () => setState(() => _viewMode = 0),
                  ),
                ),
                Expanded(
                  child: _ModeTab(
                    label: s.monsterViewHeroes,
                    icon: Icons.stars_rounded,
                    selected: _viewMode == 1,
                    onTap: () => setState(() => _viewMode = 1),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: _viewMode == 1
              ? _HeroPriorityList(isArabic: widget.state.isArabic)
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                  children: [
                    // Search box
                    TextField(
                      controller: _searchCtrl,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: s.searchMonstersHint,
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.textMuted,
                        ),
                        suffixIcon: query.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () {
                                  _searchCtrl.clear();
                                  setState(() {});
                                },
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Filters + F2P/P2P switch
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ChoiceChip(
                          label: Text(
                            '${s.filterAll} (${MonstersData.allMonsters.length})',
                          ),
                          selected: _damageFilter == null,
                          onSelected: (_) =>
                              setState(() => _damageFilter = null),
                        ),
                        ChoiceChip(
                          avatar: Icon(
                            Icons.local_fire_department_rounded,
                            size: 16,
                            color: _damageFilter == DamageType.physical
                                ? AppColors.physical
                                : AppColors.textMuted,
                          ),
                          label: Text(s.filterPhysical),
                          selected: _damageFilter == DamageType.physical,
                          selectedColor: AppColors.physicalSoft,
                          onSelected: (_) => setState(
                            () => _damageFilter = DamageType.physical,
                          ),
                        ),
                        ChoiceChip(
                          avatar: Icon(
                            Icons.auto_fix_high_rounded,
                            size: 16,
                            color: _damageFilter == DamageType.magic
                                ? AppColors.magic
                                : AppColors.textMuted,
                          ),
                          label: Text(s.filterMagic),
                          selected: _damageFilter == DamageType.magic,
                          selectedColor: AppColors.magicSoft,
                          onSelected: (_) => setState(
                            () => _damageFilter = DamageType.magic,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Global F2P / P2P toggle
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _SquadToggleButton(
                              label: s.squadF2p,
                              active: !_showP2p,
                              activeColor: AppColors.success,
                              onTap: () => setState(() => _showP2p = false),
                            ),
                          ),
                          Expanded(
                            child: _SquadToggleButton(
                              label: s.squadP2p,
                              active: _showP2p,
                              activeColor: AppColors.gold,
                              onTap: () => setState(() => _showP2p = true),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 48),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 42,
                              color: AppColors.textMuted,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              s.noResults,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      for (final monster in filtered) ...[
                        _MonsterCard(
                          monster: monster,
                          isArabic: widget.state.isArabic,
                          showP2p: _showP2p,
                          expanded: _expandedMonsterId == monster.id,
                          onToggleExpand: () {
                            setState(() {
                              _expandedMonsterId =
                                  _expandedMonsterId == monster.id
                                      ? null
                                      : monster.id;
                            });
                          },
                        ),
                        const SizedBox(height: 10),
                      ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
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

class _SquadToggleButton extends StatelessWidget {
  const _SquadToggleButton({
    required this.label,
    required this.active,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? activeColor.withValues(alpha: 0.16) : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: active ? activeColor : AppColors.textMuted,
              fontSize: 12.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _MonsterCard extends StatelessWidget {
  const _MonsterCard({
    required this.monster,
    required this.isArabic,
    required this.showP2p,
    required this.expanded,
    required this.onToggleExpand,
  });

  final MonsterEntry monster;
  final bool isArabic;
  final bool showP2p;
  final bool expanded;
  final VoidCallback onToggleExpand;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(isArabic);
    final isPhysical = monster.weakTo == DamageType.physical;
    final dmgColor = isPhysical ? AppColors.physical : AppColors.magic;
    final dmgSoft = isPhysical ? AppColors.physicalSoft : AppColors.magicSoft;
    final lineup = showP2p ? monster.p2pLineup : monster.f2pLineup;
    final squadColor = showP2p ? AppColors.gold : AppColors.success;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onToggleExpand,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: expanded
                  ? dmgColor.withValues(alpha: 0.5)
                  : AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: dmgSoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: dmgColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Icon(
                      isPhysical
                          ? Icons.local_fire_department_rounded
                          : Icons.auto_fix_high_rounded,
                      color: dmgColor,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic ? monster.nameAr : monster.nameEn,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isArabic ? monster.nameEn : monster.nameAr,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: dmgSoft,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: dmgColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      isPhysical ? s.filterPhysical : s.filterMagic,
                      style: TextStyle(
                        color: dmgColor,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    expanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
              const SizedBox(height: 11),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final hero in lineup)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: squadColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: squadColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        isArabic ? hero.ar : hero.en,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (expanded) ...[
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, size: 16, color: dmgColor),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isArabic ? monster.tipAr : monster.tipEn,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      size: 16,
                      color: AppColors.gold,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isArabic
                            ? monster.priorityGearAr
                            : monster.priorityGearEn,
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroPriorityList extends StatelessWidget {
  const _HeroPriorityList({required this.isArabic});

  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(isArabic);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            s.heroPriorityTitle,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        for (var i = 0; i < MonstersData.f2pHeroPriority.length; i++) ...[
          _HeroPriorityCard(
            rank: i + 1,
            hero: MonstersData.f2pHeroPriority[i],
            isArabic: isArabic,
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _HeroPriorityCard extends StatelessWidget {
  const _HeroPriorityCard({
    required this.rank,
    required this.hero,
    required this.isArabic,
  });

  final int rank;
  final HeroPriorityEntry hero;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final isPhys = hero.type == DamageType.physical;
    final color = isPhys ? AppColors.physical : AppColors.magic;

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
              color: AppColors.goldSoft,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.45)),
            ),
            child: Text(
              '#$rank',
              style: const TextStyle(
                color: AppColors.gold,
                fontSize: 13,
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
                        isArabic ? hero.nameAr : hero.nameEn,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14.5,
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
                        color: color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isArabic ? hero.roleAr : hero.roleEn,
                        style: TextStyle(
                          color: color,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  isArabic ? hero.noteAr : hero.noteEn,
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
