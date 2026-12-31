// C-09 on screen: SCR-11 Report Detail opens SCR-06 in edit mode.
import 'package:fixmycity/app.dart';
import 'package:fixmycity/crm/crm_app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:fixmycity/ui/screens/new_report_screen.dart';
import 'package:fixmycity/ui/screens/report_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

Future<void> _tap(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

/// Dana's streetlight report R-2 is Submitted, her pothole R-1 is not.
Future<AppState> _open(
  WidgetTester tester, {
  String category = 'Streetlights',
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final state = createDemoState(now: _now)..signedIn(demoResident);
  await tester.pumpWidget(FixMyCityApp(state: state));
  await tester.pumpAndSettle();
  await _tap(tester, find.text('My Reports').last);
  await _tap(tester, find.text(category));
  expect(find.byType(ReportDetailScreen), findsOne);
  return state;
}

Finder _field(String text) => find.widgetWithText(TextField, text);

void main() {
  testWidgets('the owner corrects the description (AC-20.1)', (tester) async {
    final state = await _open(tester);
    await _tap(tester, find.text('Edit report'));
    expect(find.byType(NewReportScreen), findsOne);

    await tester.scrollUntilVisible(
      _field('Streetlight off for three nights.'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(
      _field('Streetlight off for three nights.'),
      'It flickers all night.',
    );
    await _tap(tester, find.text('Save changes'));

    expect(find.byType(NewReportScreen), findsNothing);
    expect(find.text('Your changes are saved.'), findsOne);
    expect(find.textContaining('It flickers all night.'), findsOne);
    await _tap(tester, find.text('Status history'));
    expect(find.text('Report edited'), findsOne);
    expect(find.textContaining('Streetlight off for three nights.'), findsOne);
    final stored = state.repository.reportFor(demoResident, 'R-2');
    expect(state.isUpdated(stored), isFalse, reason: 'her own change');
  });

  testWidgets('a report under review cannot be edited', (tester) async {
    await _open(tester, category: 'Road and potholes');
    expect(find.text('Edit report'), findsNothing);
  });

  testWidgets('review that starts meanwhile refuses the edit (AC-20.3)', (
    tester,
  ) async {
    final state = await _open(tester);
    await _tap(tester, find.text('Edit report'));
    await _tap(tester, find.byType(DropdownButtonFormField<ReportCategory>));
    await _tap(tester, find.text('Other').last);
    final version = state.repository.reportFor(demoResident, 'R-2').version;
    await state.gateway.changeStatus(
      demoOperator,
      'R-2',
      seenVersion: version,
      to: ReportStatus.inReview,
    );
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Save changes'));

    expect(find.textContaining('review of this report has started'), findsOne);
    expect(find.byType(NewReportScreen), findsNothing);
    expect(find.text('In Review'), findsWidgets);
    expect(find.text('Edit report'), findsNothing);
    expect(
      state.repository.reportFor(demoResident, 'R-2').category,
      ReportCategory.streetlights,
    );
  });

  testWidgets('a withdrawal that comes too late says why (AC-20.3)', (
    tester,
  ) async {
    final state = await _open(tester);
    await _tap(tester, find.text('Withdraw report'));
    await state.gateway.changeStatus(
      demoOperator,
      'R-2',
      seenVersion: state.repository.reportFor(demoResident, 'R-2').version,
      to: ReportStatus.inReview,
    );
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Withdraw report').last);
    expect(find.textContaining('review of this report has started'), findsOne);
    expect(find.text('In Review'), findsWidgets);
  });

  testWidgets('an emptied street is refused next to the field (AC-20.4)', (
    tester,
  ) async {
    final state = await _open(tester);
    await _tap(tester, find.text('Edit report'));
    await tester.scrollUntilVisible(
      _field('Herzl Street'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(_field('Herzl Street'), '');
    await _tap(tester, find.text('Save changes'));
    expect(find.byType(NewReportScreen), findsOne);
    await tester.scrollUntilVisible(
      find.text('Enter the public street or area.'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      state.repository.reportFor(demoResident, 'R-2').streetOrArea,
      'Herzl Street',
    );
  });

  testWidgets('leaving asks only when something changed', (tester) async {
    await _open(tester);
    await _tap(tester, find.text('Edit report'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(NewReportScreen), findsNothing);

    await _tap(tester, find.text('Edit report'));
    await _tap(tester, find.byType(DropdownButtonFormField<ReportCategory>));
    await _tap(tester, find.text('Other').last);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Leave without saving?'), findsOne);
    await _tap(tester, find.text('Leave'));
    expect(find.byType(NewReportScreen), findsNothing);
  });

  testWidgets('no photo goes to the AI while editing', (tester) async {
    final state = await _open(tester);
    state.answerAiExplanation(accepted: true);
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Edit report'));
    await _tap(tester, find.text('+ Add photo'));
    await _tap(tester, find.text('Unclear photo'));
    expect(find.textContaining('Analysing'), findsNothing);
    expect(find.textContaining('AI'), findsNothing);
  });

  testWidgets('the CRM dashboard names the edit', (tester) async {
    tester.view.physicalSize = const Size(1440, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = createDemoState(now: _now);
    final before = state.repository.reportFor(demoResident, 'R-2');
    await state.gateway.edit(
      demoResident,
      'R-2',
      ReportDraft(
        submissionId: 'edit',
        photos: before.photos,
        category: before.category,
        locationText: before.locationText,
        coordinates: '32.79000, 35.53000',
        streetOrArea: before.streetOrArea,
        description: before.description,
        ai: const AiRecord(),
      ),
    );
    state.signedIn(demoOperator);
    await tester.pumpWidget(CrmApp(state: state));
    await tester.pumpAndSettle();
    expect(find.textContaining('#FM-2 was edited'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('coordinates in the history are for Operators only (FR-44)', (
    tester,
  ) async {
    final report = seedReports(_now)
        .firstWhere((r) => r.id == 'R-2')
        .copyWith(
          history: [
            HistoryEntry(
              kind: HistoryKind.edited,
              actor: HistoryActor.resident,
              at: _now,
              changes: const [
                FieldChange(
                  EditField.position,
                  from: '32.7915, 35.5322',
                  to: '32.79000, 35.53000',
                ),
              ],
            ),
          ],
        );
    for (final (user, visible) in [
      (demoResident, findsNothing),
      (demoOperator, findsOne),
    ]) {
      final state = createDemoState(now: _now)..signedIn(user);
      await tester.pumpWidget(
        AppScope(
          key: ValueKey(user.id),
          state: state,
          child: MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: HistoryList(report: report)),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Report edited'), findsOne);
      expect(find.textContaining('32.79000'), visible);
    }
  });
}
