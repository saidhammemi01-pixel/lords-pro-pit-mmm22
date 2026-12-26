import '../models/game_models.dart';

class ProgressionData {
  const ProgressionData._();

  static const List<GuideStage> stages = [
    GuideStage(
      id: 'stage_early',
      titleAr: 'المرحلة 1: الانطلاقة القوية (قلعة 1 - 17)',
      titleEn: 'Phase 1: Fast Early Growth (Castle 1–17)',
      badgeAr: 'مبتدئ',
      badgeEn: 'Early',
      steps: [
        GuideStep(
          id: 's1_guild',
          titleAr: 'انضم إلى تحالف نشط فوراً',
          titleEn: 'Join an active Guild immediately',
          detailAr: 'المساعدات اليومية وهدايا صيد الوحوش تختصر أسابيع من وقت التطوير.',
          detailEn: 'Guild helps and monster gift boxes save weeks of speedups and gems.',
        ),
        GuideStep(
          id: 's1_academy_econ',
          titleAr: 'طوّر بحث البناء والسرعة أولاً',
          titleEn: 'Prioritize Construction & Economy research',
          detailAr: 'ارفع سرعة البناء وتقليل تكاليف الأبحاث قبل القفز إلى أبحاث الدفاع أو الفخاخ.',
          detailEn: 'Max Construction Speed first to lower every future building timer.',
        ),
        GuideStep(
          id: 's1_heroes',
          titleAr: 'اجمع ميداليات المحتال وروز نايت',
          titleEn: 'Farm Trickster & Rose Knight medals daily',
          detailAr: 'المحتال يسرّع الأبحاث +25% عند الذهبي، وروز نايت أساسية للحرب والصيد.',
          detailEn: 'Trickster boosts research speed +25% at Gold; Rose Knight leads your army.',
        ),
        GuideStep(
          id: 's1_c17',
          titleAr: 'وصل إلى القلعة 17 لفتح جنود T3',
          titleEn: 'Rush Castle 17 to unlock T3 troops',
          detailAr: 'توقف مؤقتاً عن بناء الجيوش الضخمة من T1 وابدأ الاعتماد على T3.',
          detailEn: 'Hold off on heavy T1 training and make T3 your early fighting core.',
        ),
        GuideStep(
          id: 's1_gear',
          titleAr: 'اصنع عتاد البناء والأبحاث',
          titleEn: 'Craft basic Construction & Research gear',
          detailAr: 'بدّل إلى عتاد البناء قبل البدء بأي مبنى، وعتاد الأبحاث قبل أي بحث.',
          detailEn: 'Swap into Lunar Flute, Sentinel Circlet, and Noceros gear before tapping upgrade.',
        ),
      ],
    ),
    GuideStage(
      id: 'stage_mid',
      titleAr: 'المرحلة 2: التثبيت وبناء القوة (قلعة 17 - 24)',
      titleEn: 'Phase 2: Building Momentum (Castle 17–24)',
      badgeAr: 'متوسط',
      badgeEn: 'Mid',
      steps: [
        GuideStep(
          id: 's2_monster_tree',
          titleAr: 'طوّر شجرة صيد الوحوش في الأكاديمية',
          titleEn: 'Invest in the Monster Hunt research tree',
          detailAr: 'ارفع تقليل استهلاك الطاقة وزيادة الحد الأقصى وسرعة الاستعادة لمضاعفة جوائزك.',
          detailEn: 'Upgrade Energy Saver, Max Energy, and Recovery for better guild gifts.',
        ),
        GuideStep(
          id: 's2_trove',
          titleAr: 'ارفع خزينة الكنوز (Treasure Trove) للمستوى 9',
          titleEn: 'Upgrade Treasure Trove toward Level 9',
          detailAr: 'أفضل استثمار مجاني للجواهر على المدى الطويل داخل اللعبة.',
          detailEn: 'Highest long-term passive gem return available for F2P players.',
        ),
        GuideStep(
          id: 's2_infirm_manor',
          titleAr: 'وزّع القصور والمشافي بذكاء',
          titleEn: 'Balance Manors & Infirmaries',
          detailAr: 'في مرحلة النمو: 1-2 ثكنة، 1 مشفى لكل 2-3 قصور لرفع سرعة التدريب وإنتاج الذهب.',
          detailEn: 'During growth: keep 1–2 Barracks and extra Manors for training speed & gold.',
        ),
        GuideStep(
          id: 's2_familiars',
          titleAr: 'افتح المخلوقات السحرية (Familiars)',
          titleEn: 'Unlock Pact 1–3 Familiars early',
          detailAr: 'تمنحك موارد مجانية، سرعة أبحاث، وتدريباً إضافياً للجنود يومياً.',
          detailEn: 'Passive daily skills give free energy, holy stars, gems, and research boosts.',
        ),
        GuideStep(
          id: 's2_vip',
          titleAr: 'احرص على رفع مستوى VIP',
          titleEn: 'Push VIP level with Guild Coins & events',
          detailAr: 'VIP 12 و13 يمنحانك فتح مهام الإدارة والتحالف تلقائياً ومكافآت كبيرة.',
          detailEn: 'Higher VIP unlocks instant quests, extra bravehearts, and free speedups.',
        ),
      ],
    ),
    GuideStage(
      id: 'stage_c25',
      titleAr: 'المرحلة 3: الطريق إلى القلعة 25 والأكاديمية 25',
      titleEn: 'Phase 3: Castle 25 & Academy 25',
      badgeAr: 'متقدم',
      badgeEn: 'C25',
      steps: [
        GuideStep(
          id: 's3_c25',
          titleAr: 'أكمل القلعة مستوى 25',
          titleEn: 'Reach Castle Level 25',
          detailAr: 'تفتح لك 5 مسيرات جيش، حجم جيش 200,000، و3 خانات إكسسوارات في العتاد!',
          detailEn: 'Unlocks 5 marches, 200K army size, 30 guild helps, and 3rd accessory slot.',
        ),
        GuideStep(
          id: 's3_gold_hammers',
          titleAr: 'وفّر 18+ مطرقة ذهبية (Gold Hammers)',
          titleEn: 'Gather 18+ Gold Hammers for Lv25 buildings',
          detailAr: 'كل مبنى للوصول إلى المستوى 25 يتطلب مطرقة ذهبية (2000 جوهرة لكل واحدة).',
          detailEn: 'Academy 25 indirectly requires bringing one of nearly every building to Lv25.',
        ),
        GuideStep(
          id: 's3_battle_hall',
          titleAr: 'ارفع قاعة القتال (Battle Hall) للمستوى 25',
          titleEn: 'Max Battle Hall to Lv25 (20,000 War Tomes)',
          detailAr: 'تحتاج إلى 20,000 كتاب حرب + سفارة مستوى 25.',
          detailEn: 'Requires 20,000 War Tomes total plus Embassy Lv25.',
        ),
        GuideStep(
          id: 's3_prison',
          titleAr: 'ارفع السجن (Prison) للمستوى 25',
          titleEn: 'Max Prison to Lv25 (20,000 Steel Cuffs)',
          detailAr: 'تحتاج إلى 20,000 أصفاد فولاذية + قصر (Manor) مستوى 25.',
          detailEn: 'Requires 20,000 Steel Cuffs total plus Manor Lv25.',
        ),
        GuideStep(
          id: 's3_altar',
          titleAr: 'ارفع المذبح (Altar) للمستوى 25',
          titleEn: 'Max Altar to Lv25 (20,000 Soul Crystals)',
          detailAr: 'تحتاج إلى 20,000 بلورة روح + سجن مستوى 25، بعدها افتح الأكاديمية 25.',
          detailEn: 'Requires 20,000 Soul Crystals total plus Prison Lv25 to unlock Academy 25.',
        ),
      ],
    ),
    GuideStage(
      id: 'stage_t4',
      titleAr: 'المرحلة 4: فتح جنود T4 والاحتراف',
      titleEn: 'Phase 4: Unlocking T4 Troops',
      badgeAr: 'T4',
      badgeEn: 'T4',
      steps: [
        GuideStep(
          id: 's4_econ10',
          titleAr: 'أنهِ شجرة الاقتصاد للمستوى 10',
          titleEn: 'Max Economy research tree to Lv10',
          detailAr: 'ملاحظة مهمة: يمكنك ترك بحث «حصاد الجواهر» (Gem Harvesting) دون إكمال!',
          detailEn: 'Important: Gem Harvesting is NOT required to unlock T4 troops.',
        ),
        GuideStep(
          id: 's4_mil10',
          titleAr: 'أنهِ شجرة الجيش (Military) للمستوى 10',
          titleEn: 'Max Military research tree to Lv10',
          detailAr: 'ركز على أبحاث هجوم وصحة ودفاع المشاة والرماة والفرسان حتى تصل إلى T4.',
          detailEn: 'Complete Army Offense, Defense, Health, and all T4 unlock prerequisites.',
        ),
        GuideStep(
          id: 's4_hell',
          titleAr: 'اجمع التسريعات وافتحها في فعاليات الجحيم (Watcher)',
          titleEn: 'Time big researches with Watcher Hell Events',
          detailAr: 'استخدم التسريعات والتكنولاب أثناء فعاليات الجحيم لجمع ميداليات الحارس (Watcher).',
          detailEn: 'Always pop speedups during Watcher Hell Events to earn free Watcher medals.',
        ),
        GuideStep(
          id: 's4_comp',
          titleAr: 'ابنِ جيشاً متوازناً (T4 + درع T2)',
          titleEn: 'Build a balanced army (T4 + T2 meat shield)',
          detailAr: 'للدفاع: أضف أعداداً كبيرة من T2 لأنها أرخص في الشفاء وتحمي جنود T4.',
          detailEn: 'When defending rallies, T2 troops absorb hits cheaper and protect your T4.',
        ),
      ],
    ),
  ];

  static const List<ResearchPriorityItem> researchPriorities = [
    ResearchPriorityItem(
      rank: 1,
      treeAr: 'الاقتصاد (Economy)',
      treeEn: 'Economy',
      priorityAr: 'أولوية قصوى',
      priorityEn: 'Highest',
      reasonAr: 'سرعة البناء أولاً، ثم باقي الشجرة إلى Lv10 (باستثناء حصاد الجواهر) لأنها شرط لـ T4.',
      reasonEn: 'Max Construction Speed first, then push tree to Lv10 (skip Gem Harvesting) for T4.',
    ),
    ResearchPriorityItem(
      rank: 2,
      treeAr: 'صيد الوحوش (Monster Hunt)',
      treeEn: 'Monster Hunt',
      priorityAr: 'مرتفعة جداً',
      priorityEn: 'Very High',
      reasonAr: 'يزيد كفاءة الطاقة اليومية ويضاعف الجوائز والهدايا لك ولتحالفك.',
      reasonEn: 'Multiplies daily energy efficiency and guild gift quality.',
    ),
    ResearchPriorityItem(
      rank: 3,
      treeAr: 'الجيش (Military)',
      treeEn: 'Military',
      priorityAr: 'مرتفعة جداً',
      priorityEn: 'Very High',
      reasonAr: 'المسار المباشر لرفع قوة جيوشك وفتح جنود T4 الأربعة.',
      reasonEn: 'Direct path to real battle stats and unlocking all four T4 troop types.',
    ),
    ResearchPriorityItem(
      rank: 4,
      treeAr: 'المخلوقات السحرية (Familiars)',
      treeEn: 'Familiars',
      priorityAr: 'متوسطة',
      priorityEn: 'Medium',
      reasonAr: 'يوفر مهارات يومية مجانية هائلة (جواهر، موارد، طاقة، تسريعات).',
      reasonEn: 'Unlocks Pact 3–4 familiars with huge passive daily value.',
    ),
    ResearchPriorityItem(
      rank: 5,
      treeAr: 'تطوير الجيش (Upgrade Military)',
      treeEn: 'Upgrade Military',
      priorityAr: 'متقدمة',
      priorityEn: 'Late Game',
      reasonAr: 'يفتح سرعة التدريب والتبديل السريع بين التشكيلات والمزيد من الدعم.',
      reasonEn: 'Adds Training Speed, quick troop swaps, and deeper war stats.',
    ),
    ResearchPriorityItem(
      rank: 6,
      treeAr: 'الدفاع (Defense)',
      treeEn: 'Defense',
      priorityAr: 'منخفضة',
      priorityEn: 'Low',
      reasonAr: 'لا تضيع تسريعاتك في الفخاخ مبكراً؛ الجدار لا يصمد أمام التجمعات الكبيرة.',
      reasonEn: 'Avoid dumping speedups into traps early—troops outperform walls.',
    ),
  ];

  static int get totalSteps =>
      stages.fold(0, (sum, stage) => sum + stage.steps.length);
}
