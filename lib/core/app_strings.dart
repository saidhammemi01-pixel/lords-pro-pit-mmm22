class AppStrings {
  AppStrings(this.isArabic);

  final bool isArabic;

  String tr(String ar, String en) => isArabic ? ar : en;

  String get appName => 'Lords pro Pit Mmm22';
  String get appTagline => tr(
        'دليلك الشامل لإتقان لوردس موبايل',
        'Your complete Lords Mobile companion',
      );
  String get langButtonLabel => isArabic ? 'EN' : 'عربي';

  // Navigation
  String get navHome => tr('الرئيسية', 'Home');
  String get navCalculator => tr('الحاسبة', 'Calculator');
  String get navMonsters => tr('الوحوش', 'Monsters');
  String get navGuide => tr('التطوير', 'Guide');

  // Home
  String get welcomeBadge => tr('إصدار المعجبين', 'FAN COMPANION');
  String get heroTitle => tr(
        'طوّر قلعتك بذكاء وسيطر على المملكة',
        'Grow smarter. Dominate the Kingdom.',
      );
  String get heroSubtitle => tr(
        'احسب التسريعات والموارد، واختر أفضل تشكيلة أبطال لكل وحش، وتابع طريقك إلى T4 خطوة بخطوة.',
        'Calculate troops & speedups, pick optimal hero squads for every monster, and track your road to T4.',
      );
  String get quickTools => tr('الأدوات الرئيسية', 'Core Tools');
  String get progressOverview => tr('تقدمك في خطة التطوير', 'Roadmap Progress');
  String get savedSpeedups => tr('إجمالي تسريعاتك', 'Saved Speedups');
  String get monstersTracked => tr('وحش مع تشكيلات', 'Monsters Covered');
  String get quickTipsTitle => tr('نصائح ذهبية سريعة', 'Pro Quick Tips');

  // Calculator
  String get calcTabTroops => tr('تدريب الجنود', 'Troop Training');
  String get calcTabSpeedups => tr('حاسبة التسريعات', 'Speedups');
  String get trainingSpeedBonus => tr('نسبة تسريع التدريب (%)', 'Training Speed Boost (%)');
  String get clearAll => tr('تصفير الكل', 'Reset All');
  String get totalResources => tr('إجمالي الموارد المطلوبة', 'Total Resources Needed');
  String get totalMight => tr('القوة المكتسبة', 'Might Gained');
  String get baseTime => tr('الوقت الأساسي', 'Base Time');
  String get realTime => tr('الوقت الفعلي', 'Real Time');
  String get totalTroops => tr('إجمالي الجنود', 'Total Troops');
  String get compareWithSpeedups =>
      tr('مقارنة مع تسريعاتي', 'Check My Speedups');
  String get efficiencyTip => tr(
        'تلميح: T3 يعطي أعلى قوة لكل 1000 مورد (53.3 قوة)، بينما T4 مخصص للقتال الفعلي.',
        'Tip: T3 yields the highest might per 1,000 resources (53.3), while T4 is for real combat.',
      );

  // Resources
  String get food => tr('قمح', 'Food');
  String get stone => tr('حجر', 'Stone');
  String get timber => tr('خشب', 'Timber');
  String get ore => tr('خام', 'Ore');
  String get gold => tr('ذهب', 'Gold');

  // Speedups
  String get targetDuration => tr('الوقت المستهدف (اختياري)', 'Target Timer (Optional)');
  String get days => tr('أيام', 'Days');
  String get hours => tr('ساعات', 'Hours');
  String get minutes => tr('دقائق', 'Minutes');
  String get youHave => tr('لديك من التسريعات', 'You Have');
  String get surplus => tr('فائض', 'Surplus');
  String get shortage => tr('نقص', 'Shortage');
  String get covered => tr('تغطي الوقت بالكامل!', 'Fully covered!');
  String get needMore => tr('تحتاج تسريعات إضافية', 'Need more speedups');
  String get linkedFromTroops => tr(
        'تم جلب الوقت الفعلي من حاسبة تدريب الجنود',
        'Linked from Troop Training real time',
      );
  String get inventoryHint => tr(
        'تُحفظ أعداد التسريعات تلقائياً على جهازك',
        'Speedup counts are saved automatically on your device',
      );

  // Monsters
  String get searchMonstersHint => tr(
        'ابحث عن وحش أو بطل...',
        'Search monster or hero...',
      );
  String get filterAll => tr('الكل', 'All');
  String get filterPhysical => tr('جسدي', 'Physical');
  String get filterMagic => tr('سحري', 'Magic');
  String get squadF2p => tr('مجاني F2P', 'F2P Squad');
  String get squadP2p => tr('مدفوع P2P', 'P2P Squad');
  String get weakAgainstPhysical => tr('ضعيف ضد الجسدي', 'Weak vs Physical');
  String get weakAgainstMagic => tr('ضعيف ضد السحري', 'Weak vs Magic');
  String get heroPriorityTitle => tr('أولوية ترقية أبطال الصيد المجانية', 'F2P Hero Priority');
  String get monsterViewList => tr('قائمة الوحوش', 'Monsters');
  String get monsterViewHeroes => tr('أولوية الأبطال', 'Hero Priority');
  String get keyTip => tr('نصيحة المواجهة', 'Battle Tip');
  String get noResults => tr('لا توجد نتائج مطابقة للبحث', 'No matching monsters found');

  // Guide
  String get guideTabRoadmap => tr('خطة التطوير', 'Roadmap');
  String get guideTabResearch => tr('الأبحاث والمباني', 'Research & T4');
  String get resetProgress => tr('إعادة الضبط', 'Reset');
  String get t4RequirementsTitle => tr(
        'متطلبات فتح جنود T4 الرسمية',
        'Official T4 Unlock Requirements',
      );
  String get researchPriorityTitle => tr(
        'ترتيب أولويات الأبحاث في الأكاديمية',
        'Academy Research Priority Order',
      );
  String get stepsCompleted => tr('خطوة مكتملة', 'steps completed');
}
