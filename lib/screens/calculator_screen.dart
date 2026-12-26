import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../data/troops_data.dart';
import '../models/game_models.dart';
import '../widgets/common_widgets.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(state.isArabic);
    final activeSubTab = state.calculatorSubTabIndex;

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
                  child: _SegmentButton(
                    label: s.calcTabTroops,
                    icon: Icons.groups_rounded,
                    selected: activeSubTab == 0,
                    onTap: () => state.setCalculatorSubTab(0),
                  ),
                ),
                Expanded(
                  child: _SegmentButton(
                    label: s.calcTabSpeedups,
                    icon: Icons.fast_forward_rounded,
                    selected: activeSubTab == 1,
                    onTap: () => state.setCalculatorSubTab(1),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: activeSubTab,
            children: [
              _TroopTrainingTab(state: state),
              _SpeedupsTab(state: state),
            ],
          ),
        ),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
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
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    color: selected ? AppColors.gold : AppColors.textSecondary,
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

class _TroopTrainingTab extends StatefulWidget {
  const _TroopTrainingTab({required this.state});

  final AppState state;

  @override
  State<_TroopTrainingTab> createState() => _TroopTrainingTabState();
}

class _TroopTrainingTabState extends State<_TroopTrainingTab> {
  final Map<String, int> _quantities = <String, int>{
    't4_inf': 10000,
  };
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};
  int _selectedTier = 4; // 0 = all, 1..4
  double _trainingSpeedBonus = 150;

  @override
  void initState() {
    super.initState();
    for (final troop in TroopsData.allTroops) {
      final initial = _quantities[troop.id] ?? 0;
      _controllers[troop.id] = TextEditingController(
        text: initial > 0 ? initial.toString() : '',
      );
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _setQty(String id, int value) {
    final safe = value < 0 ? 0 : (value > 50000000 ? 50000000 : value);
    setState(() {
      if (safe == 0) {
        _quantities.remove(id);
        _controllers[id]?.text = '';
      } else {
        _quantities[id] = safe;
        _controllers[id]?.text = safe.toString();
        _controllers[id]?.selection = TextSelection.fromPosition(
          TextPosition(offset: safe.toString().length),
        );
      }
    });
  }

  void _resetAll() {
    setState(() {
      _quantities.clear();
      for (final c in _controllers.values) {
        c.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(widget.state.isArabic);

    int totalTroops = 0;
    int food = 0;
    int stone = 0;
    int timber = 0;
    int ore = 0;
    int gold = 0;
    int might = 0;
    int baseSeconds = 0;

    for (final unit in TroopsData.allTroops) {
      final qty = _quantities[unit.id] ?? 0;
      if (qty <= 0) continue;
      totalTroops += qty;
      food += qty * unit.food;
      stone += qty * unit.stone;
      timber += qty * unit.timber;
      ore += qty * unit.ore;
      gold += qty * unit.gold;
      might += qty * unit.might;
      baseSeconds += qty * unit.baseTimeSeconds;
    }

    final realSeconds = (baseSeconds / (1.0 + _trainingSpeedBonus / 100.0)).ceil();
    final baseDuration = Duration(seconds: baseSeconds);
    final realDuration = Duration(seconds: realSeconds);

    final visibleTroops = _selectedTier == 0
        ? TroopsData.allTroops
        : TroopsData.allTroops.where((t) => t.tier == _selectedTier).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        // Live totals card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF231D13), Color(0xFF161C29)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.38)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.realTime,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          Formatters.duration(
                            realDuration,
                            isArabic: widget.state.isArabic,
                          ),
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${s.baseTime}: ${Formatters.duration(baseDuration, isArabic: widget.state.isArabic)}',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: totalTroops > 0 ? _resetAll : null,
                    icon: const Icon(Icons.refresh_rounded, size: 17),
                    label: Text(s.clearAll),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatBadge(
                      label: s.totalTroops,
                      value: Formatters.compact(totalTroops),
                      color: AppColors.magic,
                      icon: Icons.groups_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StatBadge(
                      label: s.totalMight,
                      value: '+${Formatters.compact(might)}',
                      color: AppColors.success,
                      icon: Icons.trending_up_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                s.totalResources,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ResourceChip(
                    label: s.food,
                    value: Formatters.compact(food),
                    color: AppColors.food,
                    icon: Icons.grass_rounded,
                  ),
                  ResourceChip(
                    label: s.stone,
                    value: Formatters.compact(stone),
                    color: AppColors.stone,
                    icon: Icons.landscape_rounded,
                  ),
                  ResourceChip(
                    label: s.timber,
                    value: Formatters.compact(timber),
                    color: AppColors.timber,
                    icon: Icons.park_rounded,
                  ),
                  ResourceChip(
                    label: s.ore,
                    value: Formatters.compact(ore),
                    color: AppColors.ore,
                    icon: Icons.diamond_rounded,
                  ),
                  ResourceChip(
                    label: s.gold,
                    value: Formatters.compact(gold),
                    color: AppColors.rssGold,
                    icon: Icons.monetization_on_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: realSeconds > 0
                      ? () => widget.state
                          .sendTrainingDurationToSpeedups(realDuration)
                      : null,
                  icon: const Icon(Icons.fast_forward_rounded, size: 19),
                  label: Text(s.compareWithSpeedups),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Training Speed Bonus slider card
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.trainingSpeedBonus,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.goldSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '+${_trainingSpeedBonus.round()}%',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              Slider(
                value: _trainingSpeedBonus,
                min: 0,
                max: 700,
                divisions: 70,
                onChanged: (value) {
                  setState(() => _trainingSpeedBonus = value);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Tier selector chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final tier in [4, 3, 2, 1, 0])
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(tier == 0 ? s.filterAll : 'T$tier'),
                    selected: _selectedTier == tier,
                    onSelected: (_) => setState(() => _selectedTier = tier),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Troop rows
        for (final unit in visibleTroops) ...[
          _TroopInputCard(
            unit: unit,
            isArabic: widget.state.isArabic,
            quantity: _quantities[unit.id] ?? 0,
            controller: _controllers[unit.id]!,
            onChanged: (val) => _setQty(unit.id, val),
          ),
          const SizedBox(height: 10),
        ],

        // Tip box
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: AppColors.magicSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.magic.withValues(alpha: 0.3)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb_rounded, color: AppColors.magic, size: 19),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  s.efficiencyTip,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TroopInputCard extends StatelessWidget {
  const _TroopInputCard({
    required this.unit,
    required this.isArabic,
    required this.quantity,
    required this.controller,
    required this.onChanged,
  });

  final TroopUnit unit;
  final bool isArabic;
  final int quantity;
  final TextEditingController controller;
  final ValueChanged<int> onChanged;

  IconData _typeIcon(TroopType type) => switch (type) {
        TroopType.infantry => Icons.shield_rounded,
        TroopType.ranged => Icons.gps_fixed_rounded,
        TroopType.cavalry => Icons.directions_run_rounded,
        TroopType.siege => Icons.fort_rounded,
      };

  Color _typeColor(TroopType type) => switch (type) {
        TroopType.infantry => AppColors.physical,
        TroopType.ranged => AppColors.magic,
        TroopType.cavalry => AppColors.success,
        TroopType.siege => AppColors.gold,
      };

  @override
  Widget build(BuildContext context) {
    final color = _typeColor(unit.type);
    final active = quantity > 0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: active ? color.withValues(alpha: 0.55) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(_typeIcon(unit.type), color: color, size: 20),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic ? unit.nameAr : 'T${unit.tier} ${unit.nameEn}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${unit.might} ${isArabic ? 'قوة' : 'might'} • ${unit.baseTimeSeconds}${isArabic ? 'ث' : 's'} • ${isArabic ? unit.nameEn : unit.nameAr.replaceAll('T${unit.tier} ', '')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 108,
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  decoration: const InputDecoration(
                    hintText: '0',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                  ),
                  onChanged: (raw) => onChanged(int.tryParse(raw) ?? 0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final inc in [1000, 10000, 50000, 100000])
                _MiniQuickButton(
                  label: '+${Formatters.compact(inc)}',
                  onTap: () => onChanged(quantity + inc),
                ),
              if (quantity > 0)
                _MiniQuickButton(
                  label: isArabic ? 'مسح' : 'Clear',
                  isDestructive: true,
                  onTap: () => onChanged(0),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniQuickButton extends StatelessWidget {
  const _MiniQuickButton({
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final fg = isDestructive ? AppColors.physical : AppColors.textSecondary;
    return Material(
      color: isDestructive
          ? AppColors.physicalSoft
          : AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: isDestructive
                  ? AppColors.physical.withValues(alpha: 0.35)
                  : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _SpeedupsTab extends StatefulWidget {
  const _SpeedupsTab({required this.state});

  final AppState state;

  @override
  State<_SpeedupsTab> createState() => _SpeedupsTabState();
}

class _SpeedupsTabState extends State<_SpeedupsTab> {
  final _daysCtrl = TextEditingController();
  final _hoursCtrl = TextEditingController();
  final _minsCtrl = TextEditingController();
  Duration? _lastLinkedApplied;

  @override
  void dispose() {
    _daysCtrl.dispose();
    _hoursCtrl.dispose();
    _minsCtrl.dispose();
    super.dispose();
  }

  void _syncLinkedDuration() {
    final linked = widget.state.linkedTrainingDuration;
    if (linked != null && linked != _lastLinkedApplied) {
      _lastLinkedApplied = linked;
      final d = linked.inDays;
      final h = linked.inHours.remainder(24);
      final m = linked.inMinutes.remainder(60) +
          (linked.inSeconds.remainder(60) > 0 ? 1 : 0);
      _daysCtrl.text = d > 0 ? d.toString() : '';
      _hoursCtrl.text = h > 0 ? h.toString() : '';
      _minsCtrl.text = m > 0 ? m.toString() : '';
    }
  }

  Duration get _targetDuration {
    final d = int.tryParse(_daysCtrl.text) ?? 0;
    final h = int.tryParse(_hoursCtrl.text) ?? 0;
    final m = int.tryParse(_minsCtrl.text) ?? 0;
    return Duration(days: d, hours: h, minutes: m);
  }

  @override
  Widget build(BuildContext context) {
    _syncLinkedDuration();
    final s = AppStrings(widget.state.isArabic);
    final available =
        widget.state.totalSpeedupDuration(TroopsData.speedupDurationIndex);
    final target = _targetDuration;
    final diffSeconds = available.inSeconds - target.inSeconds;
    final hasTarget = target.inSeconds > 0;
    final ratio = hasTarget
        ? (available.inSeconds / target.inSeconds).clamp(0.0, 1.0)
        : 0.0;
    final covered = hasTarget && diffSeconds >= 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        // Summary card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: hasTarget
                  ? (covered
                      ? [const Color(0xFF132D22), AppColors.surface]
                      : [const Color(0xFF331B1E), AppColors.surface])
                  : [const Color(0xFF14273D), AppColors.surface],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: hasTarget
                  ? (covered
                      ? AppColors.success.withValues(alpha: 0.45)
                      : AppColors.physical.withValues(alpha: 0.45))
                  : AppColors.magic.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.youHave,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          Formatters.duration(
                            available,
                            isArabic: widget.state.isArabic,
                          ),
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: available.inSeconds > 0
                        ? widget.state.resetSpeedups
                        : null,
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: Text(s.clearAll),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              if (hasTarget) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      covered ? AppColors.success : AppColors.physical,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      covered ? s.covered : s.needMore,
                      style: TextStyle(
                        color: covered ? AppColors.success : AppColors.physical,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${covered ? s.surplus : s.shortage}: ${Formatters.duration(Duration(seconds: diffSeconds.abs()), isArabic: widget.state.isArabic)}',
                      style: TextStyle(
                        color: covered ? AppColors.success : AppColors.physical,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Text(
                s.inventoryHint,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Target timer inputs
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.targetDuration,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (hasTarget)
                    InkWell(
                      onTap: () {
                        setState(() {
                          _daysCtrl.clear();
                          _hoursCtrl.clear();
                          _minsCtrl.clear();
                          _lastLinkedApplied = null;
                        });
                        widget.state.clearLinkedTrainingDuration();
                      },
                      child: Text(
                        s.clearAll,
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              if (widget.state.linkedTrainingDuration != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.link_rounded, size: 14, color: AppColors.gold),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        s.linkedFromTroops,
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _TargetField(
                      controller: _daysCtrl,
                      label: s.days,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TargetField(
                      controller: _hoursCtrl,
                      label: s.hours,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TargetField(
                      controller: _minsCtrl,
                      label: s.minutes,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Speedup items list
        for (final item in TroopsData.speedups) ...[
          _SpeedupRow(
            item: item,
            count: widget.state.speedupCount(item.id),
            isArabic: widget.state.isArabic,
            onChanged: (next) => widget.state.setSpeedupCount(item.id, next),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _TargetField extends StatelessWidget {
  const _TargetField({
    required this.controller,
    required this.label,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textAlign: TextAlign.center,
      onChanged: onChanged,
      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: '0',
      ),
    );
  }
}

class _SpeedupRow extends StatelessWidget {
  const _SpeedupRow({
    required this.item,
    required this.count,
    required this.isArabic,
    required this.onChanged,
  });

  final SpeedupItem item;
  final int count;
  final bool isArabic;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final totalItemDuration = Duration(seconds: count * item.seconds);
    final isBig = item.seconds >= 86400;
    final accent = isBig ? AppColors.gold : AppColors.magic;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: count > 0 ? accent.withValues(alpha: 0.45) : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              item.id,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? item.labelAr : item.labelEn,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (count > 0)
                  Text(
                    '= ${Formatters.duration(totalItemDuration, isArabic: isArabic)}',
                    style: TextStyle(
                      color: accent,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          _StepIconButton(
            icon: Icons.remove_rounded,
            onTap: count > 0 ? () => onChanged(count - 1) : null,
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 38),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              '$count',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          _StepIconButton(
            icon: Icons.add_rounded,
            onTap: () => onChanged(count + 1),
          ),
          const SizedBox(width: 6),
          _MiniQuickButton(
            label: '+10',
            onTap: () => onChanged(count + 10),
          ),
        ],
      ),
    );
  }
}

class _StepIconButton extends StatelessWidget {
  const _StepIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Material(
      color: AppColors.surfaceElevated,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: SizedBox(
          width: 30,
          height: 30,
          child: Icon(
            icon,
            size: 18,
            color: enabled ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
