import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honour_90/data/scan_data.dart';
import 'package:honour_90/main.dart';

Future<void> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const Honour90App());
}

void main() {
  testWidgets('home shows Honor 90, health score and nav',
      (tester) async {
    await pumpApp(tester);
    expect(find.text('Honor 90'), findsWidgets);
    expect(find.text('5.0 / 10'), findsOneWidget);
    expect(find.text('Storage'), findsWidgets);
    expect(find.text('Permissions'), findsWidgets);
  });

  testWidgets('scan tab lists all 7 phases', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Scan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Phase 1'), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('Phase 7'), 500.0);
    await tester.pumpAndSettle();
    expect(find.textContaining('Phase 7'), findsOneWidget);
    expect(find.textContaining('Graphics, Jank'), findsOneWidget);
  });

  testWidgets('permissions tab lists P1–P9 and confirms one',
      (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Permissions'));
    await tester.pumpAndSettle();
    expect(find.textContaining('P1'), findsOneWidget);
    expect(find.text('0 / 9 confirmed'), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('P9'), 500.0);
    await tester.pumpAndSettle();
    expect(find.textContaining('P9'), findsOneWidget);
    // Tap the P9 checkbox (last in the list, currently visible) and
    // verify it is checked — the count header is scrolled off-screen here.
    await tester.tap(find.byType(Checkbox).last);
    await tester.pump();
    expect(tester.widget<Checkbox>(find.byType(Checkbox).last).value, isTrue);
  });

  testWidgets('report tab shows verdict and root causes', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Report'));
    await tester.pumpAndSettle();
    expect(find.text('Scan report'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Storage almost full'), 500.0);
    await tester.pumpAndSettle();
    expect(find.text('Storage almost full'), findsOneWidget);
    expect(find.text('Background overload'), findsOneWidget);
  });

  testWidgets('fixes tab shows 11 fixes and asks before applying',
      (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Fixes'));
    await tester.pumpAndSettle();
    expect(find.text('Fix plan'), findsWidgets);
    expect(find.text('Free storage'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Reboot'), 500.0);
    await tester.pumpAndSettle();
    expect(find.text('Reboot'), findsOneWidget);
    await tester.tap(find.text('Ask to apply').last);
    await tester.pumpAndSettle();
    expect(find.text('Yes, approve'), findsOneWidget);
    await tester.tap(find.text('Yes, approve'));
    await tester.pumpAndSettle();
    expect(find.text('Approved (demo)'), findsOneWidget);
  });

  test('data matches scan.md: 9 permissions, 7 phases, 11 fixes', () {
    expect(permissions.length, 9);
    expect(phases.length, 7);
    expect(fixes.length, 11);
    expect(healthScores.length, 7);
    expect(permissions.first.id, 'P1');
    expect(permissions.last.id, 'P9');
    expect(phases[1].title, 'Storage');
    expect(fixes.last.title, 'Reboot');
  });
}
