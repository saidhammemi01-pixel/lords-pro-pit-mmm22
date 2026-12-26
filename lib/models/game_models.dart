enum TroopType { infantry, ranged, cavalry, siege }

enum DamageType { physical, magic }

class TroopUnit {
  const TroopUnit({
    required this.id,
    required this.tier,
    required this.type,
    required this.nameEn,
    required this.nameAr,
    required this.food,
    required this.stone,
    required this.timber,
    required this.ore,
    required this.gold,
    required this.might,
    required this.baseTimeSeconds,
  });

  final String id;
  final int tier;
  final TroopType type;
  final String nameEn;
  final String nameAr;
  final int food;
  final int stone;
  final int timber;
  final int ore;
  final int gold;
  final int might;
  final int baseTimeSeconds;

  int get totalBasicResources => food + stone + timber + ore;
}

class SpeedupItem {
  const SpeedupItem({
    required this.id,
    required this.labelEn,
    required this.labelAr,
    required this.seconds,
  });

  final String id;
  final String labelEn;
  final String labelAr;
  final int seconds;
}

class HeroName {
  const HeroName(this.ar, this.en);
  final String ar;
  final String en;
}

class MonsterEntry {
  const MonsterEntry({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.weakTo,
    required this.f2pLineup,
    required this.p2pLineup,
    required this.tipAr,
    required this.tipEn,
    required this.priorityGearAr,
    required this.priorityGearEn,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final DamageType weakTo;
  final List<HeroName> f2pLineup;
  final List<HeroName> p2pLineup;
  final String tipAr;
  final String tipEn;
  final String priorityGearAr;
  final String priorityGearEn;
}

class HeroPriorityEntry {
  const HeroPriorityEntry({
    required this.nameAr,
    required this.nameEn,
    required this.type,
    required this.roleAr,
    required this.roleEn,
    required this.noteAr,
    required this.noteEn,
  });

  final String nameAr;
  final String nameEn;
  final DamageType type;
  final String roleAr;
  final String roleEn;
  final String noteAr;
  final String noteEn;
}

class GuideStep {
  const GuideStep({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.detailAr,
    required this.detailEn,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String detailAr;
  final String detailEn;
}

class GuideStage {
  const GuideStage({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.badgeAr,
    required this.badgeEn,
    required this.steps,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String badgeAr;
  final String badgeEn;
  final List<GuideStep> steps;
}

class ResearchPriorityItem {
  const ResearchPriorityItem({
    required this.rank,
    required this.treeAr,
    required this.treeEn,
    required this.priorityAr,
    required this.priorityEn,
    required this.reasonAr,
    required this.reasonEn,
  });

  final int rank;
  final String treeAr;
  final String treeEn;
  final String priorityAr;
  final String priorityEn;
  final String reasonAr;
  final String reasonEn;
}
