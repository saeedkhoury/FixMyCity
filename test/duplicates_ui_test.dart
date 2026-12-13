import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:fixmycity/ui/glass_nav_bar.dart';
import 'package:fixmycity/ui/screens/auth_screens.dart';
import 'package:fixmycity/ui/screens/duplicate_review_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

Future<AppState> _launch(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final state = createDemoState(now: _now);
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

void main() {
  group('language switch on Sign In and Settings (FR-07, D-141)', () {
    testWidgets('Home has no language switch, Settings has one', (
      tester,
    ) async {
      await _launch(tester);
      expect(find.text('العربية'), findsNothing);
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('العربية'), findsOneWidget);
    });

    testWidgets('Sign In has a language switch', (tester) async {
      await _launch(tester);
      await tester.tap(find.text('Sign In').first);
      await tester.pumpAndSettle();
      expect(find.text('العربية'), findsOneWidget);
    });

    testWidgets('a choice on Sign In applies everywhere at once', (
      tester,
    ) async {
      final state = await _launch(tester);
      await tester.tap(find.text('Sign In').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('العربية'));
      await tester.pumpAndSettle();
      expect(state.language, AppLanguage.ar);
      expect(
        Directionality.of(tester.element(find.byType(SignInScreen))),
        TextDirection.rtl,
      );
    });
  });

  testWidgets('the app shows the logo on Home', (tester) async {
    await _launch(tester);
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('the bottom bar is a floating glass bar', (tester) async {
    await _launch(tester);
    expect(find.byType(GlassNavBar), findsOneWidget);
    for (final label in ['Home', 'City Reports', 'New', 'My Reports']) {
      expect(find.text(label), findsWidgets);
    }
  });

  group('Submit offers a full-screen duplicate review', () {
    testWidgets('the review lets the resident join an existing report', (
      tester,
    ) async {
      Object? result;
      await tester.pumpWidget(
        AppScope(
          state: createDemoState(now: _now)..signedIn(demoResident),
          child: MaterialApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async => result = await Navigator.push(
                  context,
                  MaterialPageRoute<DuplicateChoice>(
                    builder: (_) => DuplicateReviewScreen(
                      candidates: [
                        DuplicateCandidate(
                          id: 'R-4',
                          category: ReportCategory.sidewalks,
                          status: ReportStatus.submitted,
                          submittedAt: _now,
                          streetOrArea: 'Ha-Yarden Street',
                          description: 'Broken paving.',
                          reportCount: 4,
                        ),
                      ],
                    ),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Possible duplicate reports'), findsOneWidget);
      expect(find.textContaining('#FM-4'), findsOneWidget);
      await tester.tap(find.textContaining('#FM-4'));
      await tester.pumpAndSettle();
      await tester.tap(find.text("Yes, it's the same issue"));
      await tester.pumpAndSettle();
      expect((result as DuplicateChoice).joinId, 'R-4');
    });

    testWidgets('"No" returns a choice without a target', (tester) async {
      Object? result;
      await tester.pumpWidget(
        AppScope(
          state: createDemoState(now: _now)..signedIn(demoResident),
          child: MaterialApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async => result = await Navigator.push(
                  context,
                  MaterialPageRoute<DuplicateChoice>(
                    builder: (_) => const DuplicateReviewScreen(candidates: []),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('No, create a new report'));
      await tester.pumpAndSettle();
      expect((result as DuplicateChoice).joinId, isNull);
    });
  });

  testWidgets('the CRM lists the problem with most duplicates first', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = createDemoState(now: _now)..signedIn(demoOperator);
    await tester.pumpWidget(CrmApp(state: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reports Queue').first);
    await tester.pumpAndSettle();

    // The table shows the count; the full label is the accessible name.
    final semantics = tester.ensureSemantics();
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel(RegExp('4 reports')), findsWidgets);
    semantics.dispose();
    // Most duplicates first, by default.
    final first = tester.getTopLeft(find.text('#FM-4').first).dy;
    final second = tester.getTopLeft(find.text('#FM-2').first).dy;
    expect(first, lessThan(second));
    // A duplicate is listed with a link to its original.
    expect(find.text('#FM-6'), findsWidgets);
    await tester.pumpWidget(const SizedBox());
  });
}
