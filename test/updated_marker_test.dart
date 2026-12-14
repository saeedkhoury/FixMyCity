import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<AppState> _launchSignedIn(
  WidgetTester tester, {
  AppLanguage? language,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final state = createDemoState(
    now: DateTime(2026, 12, 3, 12),
    language: language,
  )..signedIn(demoResident);
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

void main() {
  testWidgets(
    'the My Reports tab says what its number counts (FR-36, NFR-A5)',
    (tester) async {
      final handle = tester.ensureSemantics();
      final state = await _launchSignedIn(tester);
      expect(state.updatedCount, 1);
      // Not "My Reports, 1": the screen reader must say what the 1 is.
      expect(find.bySemanticsLabel('My Reports, 1 updated'), findsOne);
      expect(find.bySemanticsLabel('My Reports, 1'), findsNothing);
      handle.dispose();
    },
  );

  testWidgets('with no updated report the tab is just "My Reports" (FR-36)', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final state = await _launchSignedIn(tester);
    final r1 = state.repository.reportFor(demoResident, 'R-1');
    state.markSeen(r1);
    await tester.pumpAndSettle();
    expect(state.updatedCount, 0);
    expect(find.bySemanticsLabel(RegExp('updated')), findsNothing);
    handle.dispose();
  });

  testWidgets('the Updated marker has an icon as well as text (SCR-05)', (
    tester,
  ) async {
    await _launchSignedIn(tester);
    await tester.tap(find.text('My Reports').first);
    await tester.pumpAndSettle();
    expect(find.text('Updated'), findsOne);
    expect(
      find.descendant(
        of: find.ancestor(
          of: find.text('Updated'),
          matching: find.byType(Container),
        ),
        matching: find.byIcon(Icons.notifications_active_outlined),
      ),
      findsWidgets,
    );
  });
}
