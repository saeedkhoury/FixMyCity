import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/ui/screens/report_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

Future<void> _open(WidgetTester tester, {required bool owner}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final state = createDemoState(now: _now)
    ..signedIn(owner ? otherResident : demoResident);
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  await tester.tap(find.text('My Reports').last);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Sidewalks').first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('an original report lists its linked duplicates in a tab', (
    tester,
  ) async {
    await _open(tester, owner: true);
    expect(find.byType(ReportDetailScreen), findsOneWidget);
    expect(find.text('Duplicates (3)'), findsOneWidget);
    await tester.tap(find.text('Duplicates (3)'));
    await tester.pumpAndSettle();
    expect(find.text('#FM-6'), findsOneWidget);
    expect(find.text('#FM-7'), findsOneWidget);
    expect(find.text('#FM-8'), findsOneWidget);
    expect(find.textContaining('4 reports in total'), findsOneWidget);
  });

  testWidgets('the Status history tab shows the timeline', (tester) async {
    await _open(tester, owner: true);
    await tester.tap(find.text('Status history'));
    await tester.pumpAndSettle();
    expect(find.text('Status history'), findsWidgets);
    expect(find.text('Duplicates (3)'), findsOneWidget);
  });
}
