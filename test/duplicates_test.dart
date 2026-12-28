import 'package:fixmycity/data/report_json.dart';
import 'package:fixmycity/data/report_repository.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

ReportRepository _repo() =>
    ReportRepository(seed: seedReports(_now), clock: () => _now);

ReportDraft _draft(
  String id, {
  ReportCategory category = ReportCategory.sidewalks,
  String street = 'Ha-Yarden Street',
  String? duplicateOf,
}) => ReportDraft(
  submissionId: id,
  photos: [samplePhotos.first],
  category: category,
  locationText: 'Near the school',
  coordinates: null,
  streetOrArea: street,
  description: 'Broken paving.',
  ai: const AiRecord(),
  duplicateOf: duplicateOf,
);

Matcher _refused(RepoError error) =>
    throwsA(isA<RepoException>().having((e) => e.error, 'error', error));

void main() {
  group('possible duplicates (resident warning, never blocks)', () {
    test('finds open reports of the same category on the same street', () {
      final found = _repo().possibleDuplicates(
        demoResident,
        category: ReportCategory.sidewalks,
        streetOrArea: 'ha-yarden street',
      );
      expect(found.map((c) => c.id), contains('R-4'));
    });

    test('ignores other categories and other streets', () {
      final repo = _repo();
      expect(
        repo.possibleDuplicates(
          demoResident,
          category: ReportCategory.streetlights,
          streetOrArea: 'Ha-Yarden Street',
        ),
        isEmpty,
      );
      expect(
        repo.possibleDuplicates(
          demoResident,
          category: ReportCategory.sidewalks,
          streetOrArea: 'Somewhere Else',
        ),
        isEmpty,
      );
    });

    test('never offers the reporter their own reports or final ones', () {
      final repo = _repo();
      final own = repo.possibleDuplicates(
        otherResident,
        category: ReportCategory.sidewalks,
        streetOrArea: 'Ha-Yarden Street',
      );
      expect(own.map((c) => c.id), isNot(contains('R-4')));
      final resolved = repo.possibleDuplicates(
        demoResident,
        category: ReportCategory.wasteAndDumping,
        streetOrArea: 'Neve Oz',
      );
      expect(resolved, isEmpty);
    });

    test('matches whole street words, not single letters', () {
      List<String> ids(String street) => _repo()
          .possibleDuplicates(
            demoResident,
            category: ReportCategory.sidewalks,
            streetOrArea: street,
          )
          .map((c) => c.id)
          .toList();
      expect(ids('e'), isEmpty);
      expect(ids('Street'), isEmpty);
      expect(ids('Yard'), isEmpty);
      expect(ids('Ha-Yarden St.'), contains('R-4'));
      expect(ids('ha yarden 12'), contains('R-4'));
    });

    test('street words are recognised in Arabic and Hebrew too', () {
      final repo = _repo();
      final he = repo.submit(otherResident, _draft('he', street: 'רחוב הרצל'));
      final ar = repo.submit(
        otherResident,
        _draft('ar', street: 'شارع الجليل'),
      );
      List<String> ids(String street) => repo
          .possibleDuplicates(
            demoResident,
            category: ReportCategory.sidewalks,
            streetOrArea: street,
          )
          .map((c) => c.id)
          .toList();
      expect(ids('הרצל 5'), [he.id]);
      expect(ids("רח' הרצל"), [he.id]);
      expect(ids('الجليل'), [ar.id]);
      expect(ids('רחוב'), isEmpty);
    });

    test('different house numbers on one street are different places', () {
      final repo = _repo();
      final five = repo.submit(otherResident, _draft('n5', street: 'Herzl 5'));
      List<String> ids(String street) => repo
          .possibleDuplicates(
            demoResident,
            category: ReportCategory.sidewalks,
            streetOrArea: street,
          )
          .map((c) => c.id)
          .toList();
      expect(ids('Herzl 50'), isEmpty);
      expect(ids('5'), isEmpty);
      expect(ids('Herzl'), [five.id]);
    });

    test('a candidate carries the public fields and the report count', () {
      final c = _repo()
          .possibleDuplicates(
            demoResident,
            category: ReportCategory.sidewalks,
            streetOrArea: 'Ha-Yarden Street',
          )
          .firstWhere((c) => c.id == 'R-4');
      expect(c.reportCount, greaterThanOrEqualTo(1));
      expect(c.streetOrArea, 'Ha-Yarden Street');
    });
  });

  group('linking a new report to an existing issue', () {
    test('stores duplicateOf and counts it on the original', () {
      final repo = _repo();
      final before = repo.duplicateCount('R-4');
      final report = repo.submit(
        demoResident,
        _draft('s-dup', duplicateOf: 'R-4'),
      );
      expect(report.duplicateOf, 'R-4');
      expect(repo.duplicateCount('R-4'), before + 1);
    });

    test('a duplicate of a duplicate joins the original issue', () {
      final repo = _repo();
      final first = repo.submit(
        demoResident,
        _draft('s-1', duplicateOf: 'R-4'),
      );
      final second = repo.submit(
        demoResident,
        _draft('s-2', duplicateOf: first.id),
      );
      expect(second.duplicateOf, 'R-4');
    });

    test('an unknown target is refused', () {
      expect(
        () => _repo().submit(demoResident, _draft('s-x', duplicateOf: 'R-999')),
        _refused(RepoError.notFound),
      );
    });

    test('joining a problem that ended meanwhile keeps the report alone', () {
      final repo = _repo();
      final original = repo.submit(otherResident, _draft('o'));
      repo.withdraw(otherResident, original.id);
      final report = repo.submit(
        demoResident,
        _draft('late', duplicateOf: original.id),
      );
      expect(report.status, ReportStatus.submitted);
      expect(report.duplicateOf, isNull);
    });

    test('a report never joins a problem of another category', () {
      final report = _repo().submit(
        demoResident,
        _draft(
          'other-category',
          category: ReportCategory.streetlights,
          duplicateOf: 'R-4',
        ),
      );
      expect(report.duplicateOf, isNull);
    });

    test('JSON keeps duplicateOf', () {
      final repo = _repo();
      final r = repo.submit(demoResident, _draft('s-j', duplicateOf: 'R-4'));
      expect(reportFromJson(reportToJson(r)).duplicateOf, 'R-4');
      final d = _draft('s-k', duplicateOf: 'R-4');
      expect(draftFromJson(draftToJson(d)).duplicateOf, 'R-4');
    });
  });

  group('operator priority (most duplicates first)', () {
    test('the issue with the most duplicates comes first', () {
      final repo = _repo();
      repo.submit(demoResident, _draft('a', duplicateOf: 'R-4'));
      repo.submit(demoResident, _draft('b', duplicateOf: 'R-4'));
      final issues = repo.issuesByPriority(demoOperator);
      expect(issues.first.original.id, 'R-4');
      final counts = issues.map((i) => i.duplicates.length).toList();
      expect(counts, [...counts]..sort((a, b) => b.compareTo(a)));
    });

    test('duplicates are grouped under the original, not listed alone', () {
      final repo = _repo();
      final dup = repo.submit(demoResident, _draft('a', duplicateOf: 'R-4'));
      final issues = repo.issuesByPriority(demoOperator);
      expect(issues.any((i) => i.original.id == dup.id), isFalse);
      expect(
        issues
            .firstWhere((i) => i.original.id == 'R-4')
            .duplicates
            .map((r) => r.id),
        contains(dup.id),
      );
    });

    test('equal counts: the older open issue first', () {
      final issues = _repo().issuesByPriority(demoOperator);
      final single = issues
          .where((i) => i.reportCount == 1 && !isFinal(i.original.status))
          .toList();
      for (var i = 1; i < single.length; i++) {
        final earlier = single[i - 1].original.submittedAt;
        expect(earlier.isAfter(single[i].original.submittedAt), isFalse);
      }
    });

    test('only Operators can read priorities', () {
      expect(
        () => _repo().issuesByPriority(demoResident),
        _refused(RepoError.notAllowed),
      );
    });
  });

  group('the first reporter leaves a problem others also reported', () {
    /// `otherResident` reports, then three more reports join.
    (ReportRepository, Report, List<Report>) group() {
      var now = _now;
      final repo = ReportRepository(clock: () => now);
      final original = repo.submit(otherResident, _draft('o'));
      final joined = [
        for (var i = 0; i < 3; i++)
          () {
            now = now.add(const Duration(hours: 1));
            return repo.submit(
              demoResident,
              _draft('j$i', duplicateOf: original.id),
            );
          }(),
      ];
      now = now.add(const Duration(hours: 1));
      return (repo, original, joined);
    }

    test('withdrawing hands the problem to the oldest open report', () {
      final (repo, original, joined) = group();
      final withdrawn = repo.withdraw(otherResident, original.id);
      expect(withdrawn.status, ReportStatus.withdrawn);
      final lead = repo.reportFor(demoOperator, joined.first.id);
      expect(lead.duplicateOf, isNull);
      expect(lead.duplicateCount, 2);
      expect(
        lead.linked.map((l) => l.id),
        unorderedEquals([joined[1].id, joined[2].id]),
      );
      expect(repo.reportFor(demoOperator, joined[1].id).duplicateOf, lead.id);
      expect(repo.reportFor(demoOperator, original.id).linked, isEmpty);
      expect(repo.reportFor(demoOperator, original.id).duplicateCount, 0);
    });

    test('the open reports stay above a problem reported once', () {
      final (repo, original, joined) = group();
      final single = repo.submit(
        demoResident,
        _draft('single', street: 'Elsewhere'),
      );
      repo.withdraw(otherResident, original.id);
      expect(repo.issuesByPriority(demoOperator).map((g) => g.original.id), [
        joined.first.id,
        single.id,
        original.id,
      ]);
    });

    test('the move is recorded as automatic, not as a person', () {
      final (repo, original, joined) = group();
      repo.withdraw(otherResident, original.id);
      final lead = repo.reportFor(demoOperator, joined.first.id).history.last;
      expect(lead.kind, HistoryKind.unlinked);
      expect(lead.note, original.id);
      expect(lead.actor, HistoryActor.service);
      final moved = repo.reportFor(demoOperator, joined.last.id).history.last;
      expect(moved.kind, HistoryKind.linked);
      expect(moved.note, joined.first.id);
      expect(moved.actor, HistoryActor.service);
    });

    test('nothing moves when no joined report is still open', () {
      final (repo, original, joined) = group();
      for (final j in joined) {
        repo.withdraw(demoResident, j.id);
      }
      repo.withdraw(otherResident, original.id);
      expect(
        repo.reportFor(demoOperator, joined.first.id).duplicateOf,
        original.id,
      );
    });

    test('a rejected first report does not bury the open ones', () {
      final (repo, original, _) = group();
      final single = repo.submit(
        demoResident,
        _draft('single', street: 'Elsewhere'),
      );
      final review = repo.changeStatus(
        demoOperator,
        original.id,
        seenVersion: 1,
        to: ReportStatus.inReview,
      );
      repo.changeStatus(
        demoOperator,
        original.id,
        seenVersion: review.version,
        to: ReportStatus.rejected,
        reason: 'The photo is not clear.',
      );
      expect(repo.issuesByPriority(demoOperator).map((g) => g.original.id), [
        original.id,
        single.id,
      ]);
    });

    test('an Operator cannot link a report to a withdrawn one', () {
      final (repo, original, joined) = group();
      repo.withdraw(otherResident, original.id);
      expect(
        () => repo.linkDuplicate(
          demoOperator,
          joined.first.id,
          originalId: original.id,
        ),
        _refused(RepoError.finalStatus),
      );
    });
  });

  group('accurate duplicate counts and linked reports', () {
    test('the owner of the original sees the count and the linked ids', () {
      final mine = _repo().myReports(otherResident);
      final r4 = mine.firstWhere((r) => r.id == 'R-4');
      expect(r4.duplicateCount, 3);
      expect(
        r4.linked.map((l) => l.id),
        unorderedEquals(['R-6', 'R-7', 'R-8']),
      );
      expect(r4.linked.every((l) => !l.isOriginal), isTrue);
    });

    test('a joined report lists its original; other reports have none', () {
      final repo = _repo();
      final dup = repo.submit(demoResident, _draft('s-l', duplicateOf: 'R-4'));
      final mine = repo.reportFor(demoResident, dup.id);
      expect(mine.linked.single.id, 'R-4');
      expect(mine.linked.single.isOriginal, isTrue);
      expect(mine.duplicateCount, 0);
      expect(repo.reportFor(demoResident, 'R-1').linked, isEmpty);
    });

    test('the count grows when a new duplicate is joined', () {
      final repo = _repo();
      repo.submit(demoResident, _draft('s-c', duplicateOf: 'R-4'));
      final r4 = repo.myReports(otherResident).firstWhere((r) => r.id == 'R-4');
      expect(r4.duplicateCount, 4);
    });

    test('JSON keeps the count and the linked reports', () {
      final r4 = _repo()
          .myReports(otherResident)
          .firstWhere((r) => r.id == 'R-4');
      final back = reportFromJson(reportToJson(r4));
      expect(back.duplicateCount, 3);
      expect(
        back.linked.map((l) => l.id),
        unorderedEquals(['R-6', 'R-7', 'R-8']),
      );
    });
  });

  group('operator links and unlinks duplicates', () {
    test('linking marks the report as a duplicate of the original', () {
      final repo = _repo();
      final r = repo.linkDuplicate(demoOperator, 'R-5', originalId: 'R-4');
      expect(r.duplicateOf, 'R-4');
      expect(repo.duplicateCount('R-4'), 4);
      expect(r.history.last.kind, HistoryKind.linked);
      expect(r.history.last.note, 'R-4');
    });

    test('linking to a duplicate joins the root original', () {
      final repo = _repo();
      final r = repo.linkDuplicate(demoOperator, 'R-5', originalId: 'R-6');
      expect(r.duplicateOf, 'R-4');
    });

    test('linking moves the reports that were joined to it', () {
      final repo = _repo();
      repo.linkDuplicate(demoOperator, 'R-2', originalId: 'R-4');
      final nine = repo.reportFor(demoOperator, 'R-9');
      expect(nine.duplicateOf, 'R-4');
    });

    test('a report cannot be linked to itself or to unknown ids', () {
      final repo = _repo();
      expect(
        () => repo.linkDuplicate(demoOperator, 'R-4', originalId: 'R-4'),
        _refused(RepoError.invalidDraft),
      );
      expect(
        () => repo.linkDuplicate(demoOperator, 'R-4', originalId: 'R-999'),
        _refused(RepoError.notFound),
      );
    });

    test('unlinking makes it a standalone report again', () {
      final repo = _repo();
      final r = repo.unlinkDuplicate(demoOperator, 'R-6');
      expect(r.duplicateOf, isNull);
      expect(repo.duplicateCount('R-4'), 2);
      expect(r.history.last.kind, HistoryKind.unlinked);
    });

    test('only Operators may link or unlink', () {
      final repo = _repo();
      expect(
        () => repo.linkDuplicate(demoResident, 'R-5', originalId: 'R-4'),
        _refused(RepoError.notAllowed),
      );
      expect(
        () => repo.unlinkDuplicate(demoResident, 'R-6'),
        _refused(RepoError.notAllowed),
      );
    });
  });
}
