import 'package:fixmycity/ui/glass_button.dart';
import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_app.dart';
import 'package:fixmycity/crm/crm_map.dart';
import 'package:fixmycity/data/report_json.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<AppState> _launchCrm(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1440, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final state = createDemoState(now: DateTime(2026, 12, 3, 12));
  await tester.pumpWidget(CrmApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

Future<void> _signIn(WidgetTester tester, String email, String pw) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), email);
  await tester.enterText(fields.at(1), pw);
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
}

Future<void> _goTo(WidgetTester tester, String page) async {
  await tester.tap(find.text(page).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('residents cannot use the municipal console (FR-05)', (
    tester,
  ) async {
    await _launchCrm(tester);
    await _signIn(tester, demoResidentEmail, demoResidentPassword);
    expect(
      find.text(
        'This console is for municipal operators. Residents use the '
        'FixMyCity app.',
      ),
      findsOne,
    );
  });

  testWidgets('an operator lands on the dashboard and every page opens', (
    tester,
  ) async {
    await _launchCrm(tester);
    await _signIn(tester, demoOperatorEmail, demoOperatorPassword);
    expect(find.text('Overview of city reports'), findsOne);

    const pages = {
      'Reports Queue': 'All reports, most duplicates first',
      'City Map': 'Reports by location',
      'Duplicate Reports': 'Review and link duplicates',
      'Analytics': 'Figures from the live reports',
      'Categories': 'Reports per category',
      'Users & Operators': 'Residents and operators',
      'Settings': 'Language and demo tools',
    };
    for (final entry in pages.entries) {
      await _goTo(tester, entry.key);
      expect(find.text(entry.value), findsOne, reason: entry.key);
    }
    await _goTo(tester, 'City Map');
    expect(find.byType(CityMap), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('an operator opens a report and moves it to In Review', (
    tester,
  ) async {
    final state = await _launchCrm(tester);
    await _signIn(tester, demoOperatorEmail, demoOperatorPassword);
    await _goTo(tester, 'Reports Queue');
    expect(find.text('#FM-2'), findsWidgets);

    await tester.tap(find.text('#FM-2').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Streetlights'), findsWidgets);
    expect(find.textContaining('reports from this resident'), findsWidgets);

    await tester.tap(find.text('Update status'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(GlassPill, 'In Review'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final r2 = state.repository.reportFor(state.user!, 'R-2');
    expect(r2.status, ReportStatus.inReview);

    // Let the one-second sync clock stop with the tree.
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a new report appears in the CRM with a notification', (
    tester,
  ) async {
    final state = await _launchCrm(tester);
    await _signIn(tester, demoOperatorEmail, demoOperatorPassword);
    await _goTo(tester, 'Reports Queue');
    state.repository.submit(
      demoResident,
      ReportDraft(
        submissionId: 'live-1',
        photos: [samplePhotos[3]],
        category: ReportCategory.wasteAndDumping,
        locationText: 'Behind the school',
        coordinates: null,
        streetOrArea: 'Herzl Street',
        description: 'Bags of rubbish.',
        ai: const AiRecord(),
      ),
    );
    await state.gateway.refresh();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('NEW'), findsOne);
    expect(find.textContaining('New report #FM-100'), findsOne);
    await tester.pumpWidget(const SizedBox());
  });

  test('reports survive a JSON round trip', () {
    for (final r in seedReports(DateTime(2026, 12, 3))) {
      final back = reportFromJson(reportToJson(r));
      expect(back.id, r.id);
      expect(back.status, r.status);
      expect(back.history.length, r.history.length);
      expect(back.history.last.note, r.history.last.note);
      expect(back.submittedAt, r.submittedAt);
      expect(back.ai.accepted, r.ai.accepted);
      expect(back.photos.first.id, r.photos.first.id);
      expect(back.version, r.version);
    }
  });
}
