import 'package:fixmycity/data/report_repository.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

ReportRepository _repo() =>
    ReportRepository(seed: seedReports(_now), clock: () => _now);

ReportDraft _draft(String submissionId) => ReportDraft(
  submissionId: submissionId,
  photos: [samplePhotos.first],
  category: ReportCategory.roadAndPotholes,
  locationText: 'Next to the bakery',
  coordinates: null,
  streetOrArea: 'Herzl Street',
  description: 'A hole in the road.',
  ai: const AiRecord(suggested: ReportCategory.roadAndPotholes, accepted: true),
);

Matcher _refused(RepoError error) =>
    throwsA(isA<RepoException>().having((e) => e.error, 'error', error));

void main() {
  group('reading (FR-34, FR-38, FR-43, FR-60)', () {
    test('a Resident sees only their own reports, newest first', () {
      final mine = _repo().myReports(demoResident);
      expect(mine.map((r) => r.ownerId).toSet(), {demoResident.id});
      expect(mine.map((r) => r.id), ['R-1', 'R-2', 'R-3']);
    });

    test("a Resident cannot open another resident's report", () {
      expect(
        () => _repo().reportFor(demoResident, 'R-4'),
        _refused(RepoError.notAllowed),
      );
    });

    test('only Operators can list all reports', () {
      expect(
        _repo().allReports(demoOperator),
        hasLength(seedReports(_now).length),
      );
      expect(
        () => _repo().allReports(demoResident),
        _refused(RepoError.notAllowed),
      );
    });

    test('City Reports leaves out hidden reports (FR-67, FR-70)', () {
      final repo = _repo();
      repo.setHidden(
        demoOperator,
        'R-5',
        hidden: true,
        reason: 'Names a person',
      );
      expect(repo.cityReports(), hasLength(seedReports(_now).length - 1));
    });
  });

  group('submitting (FR-18, FR-19)', () {
    test('stores a Submitted report with a first history entry', () {
      final report = _repo().submit(demoResident, _draft('s-1'));
      expect(report.status, ReportStatus.submitted);
      expect(report.history.single.kind, HistoryKind.created);
      expect(report.ai.accepted, isTrue);
      expect(report.ai.submittedCategory, ReportCategory.roadAndPotholes);
    });

    test('the same submission twice creates one report', () {
      final repo = _repo();
      final a = repo.submit(demoResident, _draft('s-1'));
      final b = repo.submit(demoResident, _draft('s-1'));
      expect(b.id, a.id);
      expect(repo.myReports(demoResident), hasLength(4));
    });

    test('Operators cannot submit reports', () {
      expect(
        () => _repo().submit(demoOperator, _draft('s-2')),
        _refused(RepoError.notAllowed),
      );
    });
  });

  group('status changes (FR-46 to FR-50)', () {
    test('moves along an allowed transition with a note', () {
      final repo = _repo();
      final before = repo.reportFor(demoOperator, 'R-2');
      final after = repo.changeStatus(
        demoOperator,
        'R-2',
        seenVersion: before.version,
        to: ReportStatus.inReview,
        note: 'Checking with the electricity team.',
      );
      expect(after.status, ReportStatus.inReview);
      expect(after.history.last.note, 'Checking with the electricity team.');
      expect(after.history.last.from, ReportStatus.submitted);
    });

    test('refuses a transition the PRD does not allow', () {
      final repo = _repo();
      final r = repo.reportFor(demoOperator, 'R-2');
      expect(
        () => repo.changeStatus(
          demoOperator,
          'R-2',
          seenVersion: r.version,
          to: ReportStatus.resolved,
        ),
        _refused(RepoError.invalidTransition),
      );
    });

    test('rejection needs a reason that is not only spaces (FR-48)', () {
      final repo = _repo();
      final r = repo.reportFor(demoOperator, 'R-4');
      expect(
        () => repo.changeStatus(
          demoOperator,
          'R-4',
          seenVersion: r.version,
          to: ReportStatus.rejected,
          reason: '   ',
        ),
        _refused(RepoError.reasonRequired),
      );
    });

    test('a final status cannot change (FR-49)', () {
      final repo = _repo();
      final r = repo.reportFor(demoOperator, 'R-3');
      expect(
        () => repo.changeStatus(
          demoOperator,
          'R-3',
          seenVersion: r.version,
          to: ReportStatus.inReview,
        ),
        _refused(RepoError.finalStatus),
      );
    });

    test('a stale update is refused and never overwrites (FR-50)', () {
      final repo = _repo();
      final seen = repo.reportFor(demoOperator, 'R-2').version;
      repo.changeStatus(
        demoOperator,
        'R-2',
        seenVersion: seen,
        to: ReportStatus.inReview,
      );
      expect(
        () => repo.changeStatus(
          demoOperator,
          'R-2',
          seenVersion: seen,
          to: ReportStatus.inReview,
        ),
        _refused(RepoError.staleReport),
      );
      expect(repo.reportFor(demoOperator, 'R-2').history, hasLength(2));
    });

    test('Residents cannot change a status', () {
      final repo = _repo();
      expect(
        () => repo.changeStatus(
          demoResident,
          'R-2',
          seenVersion: 1,
          to: ReportStatus.inReview,
        ),
        _refused(RepoError.notAllowed),
      );
    });
  });

  test('hiding needs a reason and is recorded in the history (FR-70)', () {
    final repo = _repo();
    expect(
      () => repo.setHidden(demoOperator, 'R-5', hidden: true),
      _refused(RepoError.reasonRequired),
    );
    final hidden = repo.setHidden(
      demoOperator,
      'R-5',
      hidden: true,
      reason: 'Offensive wording',
    );
    expect(hidden.hidden, isTrue);
    expect(hidden.history.last.kind, HistoryKind.hidden);
    expect(hidden.status, ReportStatus.submitted);
  });
}
