import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

ReportDraft _draft() => ReportDraft(
  submissionId: 'joined',
  photos: [samplePhotos.first],
  category: ReportCategory.sidewalks,
  locationText: 'Near the school',
  coordinates: null,
  streetOrArea: 'Ha-Yarden Street',
  description: 'Broken paving.',
  ai: const AiRecord(),
  duplicateOf: 'R-4',
);

/// Dana is signed in, has seen everything and joins R-4 (In Review).
Future<(AppState, Report)> _joined({AppLanguage? language}) async {
  final state = createDemoState(now: _now, language: language)
    ..signedIn(demoResident);
  for (final r in state.repository.myReports(demoResident)) {
    state.markSeen(r);
  }
  final report = await state.gateway.submit(demoResident, _draft());
  state.markCreated(report);
  return (state, report);
}

void _moveOriginal(AppState state, ReportStatus to, {String? reason}) {
  final original = state.repository.reportFor(demoOperator, 'R-4');
  state.repository.changeStatus(
    demoOperator,
    'R-4',
    seenVersion: original.version,
    to: to,
    reason: reason,
  );
  state.reportsChanged();
}

Report _own(AppState state, Report r) =>
    state.repository.reportFor(demoResident, r.id);

void main() {
  test('joining a problem that is already in review is not news', () async {
    final (state, report) = await _joined();
    expect(followedStatus(_own(state, report)), ReportStatus.inReview);
    expect(state.isUpdated(_own(state, report)), isFalse);
    expect(state.updatedCount, 0);
  });

  test('progress on the original marks the joined report Updated', () async {
    final (state, report) = await _joined();
    _moveOriginal(state, ReportStatus.resolved);
    final mine = _own(state, report);
    expect(followedStatus(mine), ReportStatus.resolved);
    expect(mine.status, ReportStatus.submitted, reason: 'it is not closed');
    expect(state.isUpdated(mine), isTrue);
    expect(state.updatedCount, 1);
    state.markSeen(mine);
    expect(state.updatedCount, 0);
  });

  test('a finished report no longer follows its original', () async {
    final (state, report) = await _joined();
    state.repository.withdraw(demoResident, report.id);
    _moveOriginal(state, ReportStatus.resolved);
    expect(followedStatus(_own(state, report)), isNull);
    expect(state.updatedCount, 0);
  });

  test('a report linked by an Operator is news only when the problem is '
      'further along', () {
    final state = createDemoState(now: _now)..signedIn(demoResident);
    for (final r in state.repository.myReports(demoResident)) {
      state.markSeen(r);
    }
    // R-2 is Submitted; R-5 too, R-4 is In Review.
    state.repository.linkDuplicate(demoOperator, 'R-2', originalId: 'R-5');
    expect(state.updatedCount, 0);
    state.repository.linkDuplicate(demoOperator, 'R-2', originalId: 'R-4');
    expect(state.updatedCount, 1);
  });

  for (final language in AppLanguage.values) {
    testWidgets('both screens show the original\'s status (${language.name})', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320 * 3, 720 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (state, report) = await _joined(language: language);
      _moveOriginal(state, ReportStatus.resolved);
      final s = state.strings;
      await tester.pumpWidget(FixMyCityApp(state: state));
      await tester.pumpAndSettle();
      await tester.tap(find.text(s.t('nav.mine')).first);
      await tester.pumpAndSettle();
      expect(find.text(s.t('detail.originalReport')), findsOne);
      expect(find.text(s.t('mine.updated')), findsOne);
      await tester.tap(find.text(reportLabel(report.id)));
      await tester.pumpAndSettle();
      expect(find.text(s.t('detail.originalReport')), findsOne);
      expect(find.text(s.status(ReportStatus.resolved)), findsOne);
      expect(find.text(s.status(ReportStatus.submitted)), findsOne);
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      expect(find.text(s.t('mine.updated')), findsNothing);
    });
  }
}
