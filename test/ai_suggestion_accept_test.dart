import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/ai_service.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:fixmycity/state/new_report_controller.dart';
import 'package:fixmycity/ui/screens/new_report_parts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// An AI double that always suggests the same category.
class _FixedAi implements AiService {
  @override
  Future<AiOutcome> suggestCategory(ReportPhoto photo) async =>
      const AiOutcome(ReportCategory.roadAndPotholes);
}

Future<NewReportController> _showPanel(
  WidgetTester tester, {
  ReportCategory? chosenFirst,
}) async {
  final state = createDemoState(now: DateTime(2026, 12, 3, 12));
  final form = NewReportController(ai: _FixedAi(), aiAllowed: () => true);
  addTearDown(form.dispose);
  if (chosenFirst != null) form.selectCategory(chosenFirst);
  form.addPhoto(samplePhotos[0]);
  await tester.pumpWidget(
    AppScope(
      state: state,
      child: MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ListenableBuilder(
              listenable: form,
              builder: (context, _) => AiPanel(form: form),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return form;
}

void main() {
  test('Accept never replaces a category the Resident chose (FR-26)', () async {
    final form = NewReportController(ai: _FixedAi(), aiAllowed: () => true);
    addTearDown(form.dispose);
    form.addPhoto(samplePhotos[0]);
    form.selectCategory(ReportCategory.sidewalks);
    await Future<void>.delayed(Duration.zero);
    expect(form.suggestion, ReportCategory.roadAndPotholes);
    form.acceptSuggestion();
    expect(form.category, ReportCategory.sidewalks);
    expect(form.toDraft().ai.accepted, isFalse);
  });

  testWidgets('a suggestion shown separately offers no Accept (FR-26)', (
    tester,
  ) async {
    final form = await _showPanel(
      tester,
      chosenFirst: ReportCategory.sidewalks,
    );
    expect(form.aiPhase, AiPhase.suggested);
    expect(find.textContaining('Your choice is kept.'), findsOne);
    expect(find.text('Accept'), findsNothing);
    expect(form.category, ReportCategory.sidewalks);
  });

  testWidgets('with no category chosen, Accept still makes it the category', (
    tester,
  ) async {
    final form = await _showPanel(tester);
    expect(find.text('Accept'), findsOne);
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    expect(form.category, ReportCategory.roadAndPotholes);
    expect(form.toDraft().ai.accepted, isTrue);
  });
}
