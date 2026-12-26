import 'package:flutter_test/flutter_test.dart';
import 'package:lords_pro_pit_mmm22/core/app_state.dart';
import 'package:lords_pro_pit_mmm22/core/formatters.dart';
import 'package:lords_pro_pit_mmm22/data/monsters_data.dart';
import 'package:lords_pro_pit_mmm22/data/progression_data.dart';
import 'package:lords_pro_pit_mmm22/data/troops_data.dart';
import 'package:lords_pro_pit_mmm22/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Renders app title, Mariem22 animated footer, and toggles language', (
    WidgetTester tester,
  ) async {
    final state = AppState();
    await tester.pumpWidget(LordsProApp(state: state));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Lords pro Pit Mmm22'), findsOneWidget);
    expect(find.text('Mariem22'), findsOneWidget);
    expect(find.text('EN'), findsOneWidget);
    expect(state.textDirection, TextDirection.rtl);

    // Toggle to English
    await tester.tap(find.text('EN'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(state.textDirection, TextDirection.ltr);
    expect(find.text('عربي'), findsOneWidget);
    expect(find.text('Grow smarter. Dominate the Kingdom.'), findsOneWidget);
  });

  testWidgets('Navigates across Calculator, Monsters, and Guide tabs', (
    WidgetTester tester,
  ) async {
    final state = AppState();
    await tester.pumpWidget(LordsProApp(state: state));
    await tester.pump(const Duration(milliseconds: 100));

    // Switch to Calculator
    await tester.tap(find.text('الحاسبة'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('تدريب الجنود'), findsOneWidget);
    expect(find.text('حاسبة التسريعات'), findsOneWidget);

    // Switch to Monsters
    await tester.tap(find.text('الوحوش'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('جناح الصقيع'), findsOneWidget);

    // Switch to Guide
    await tester.tap(find.text('التطوير'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('خطة التطوير'), findsOneWidget);
    expect(find.text('الأبحاث والمباني'), findsOneWidget);

    // Mariem22 footer stays visible on all tabs
    expect(find.text('Mariem22'), findsOneWidget);
  });

  test('Data integrity and formatter checks', () {
    expect(TroopsData.allTroops.length, 16);
    expect(MonstersData.allMonsters.length, 24);
    expect(ProgressionData.totalSteps, greaterThan(15));

    final t4Inf = TroopsData.allTroops.firstWhere((t) => t.id == 't4_inf');
    expect(t4Inf.food * 10000, 10000000);
    expect(t4Inf.gold * 10000, 5000000);
    expect(t4Inf.might * 10000, 360000);

    expect(Formatters.compact(10000000), '10M');
    expect(Formatters.compact(360000), '360K');
    expect(Formatters.compact(100000), '100K');
    expect(Formatters.compact(1250), '1.25K');
    expect(Formatters.compact(1500000), '1.5M');
    expect(Formatters.compact(500), '500');
    expect(
      Formatters.duration(
        const Duration(days: 13, hours: 21, minutes: 20),
        isArabic: false,
      ),
      '13d 21h 20m',
    );
  });
}
