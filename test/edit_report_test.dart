// C-09, FR-39: the owner corrects a report while it is still Submitted.
import 'package:fixmycity/data/ai_service.dart';
import 'package:fixmycity/data/report_json.dart';
import 'package:fixmycity/data/report_repository.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/state/new_report_controller.dart';
import 'package:flutter_test/flutter_test.dart';

final DateTime _now = DateTime(2026, 12, 3, 12);

ReportRepository _repo() =>
    ReportRepository(seed: seedReports(_now), clock: () => _now);

/// The report as it is, with only the given fields changed.
ReportDraft _edited(
  Report r, {
  List<ReportPhoto>? photos,
  ReportCategory? category,
  String? locationText,
  String? coordinates,
  String? streetOrArea,
  String? description,
}) => ReportDraft(
  submissionId: 'edit',
  photos: photos ?? r.photos,
  category: category ?? r.category,
  locationText: locationText ?? r.locationText,
  coordinates: coordinates ?? r.coordinates,
  streetOrArea: streetOrArea ?? r.streetOrArea,
  description: description ?? r.description,
  ai: const AiRecord(),
);

Matcher _refused(RepoError error) =>
    throwsA(isA<RepoException>().having((e) => e.error, 'error', error));

NewReportController _form(Report report) => NewReportController(
  ai: SimulatedAiService(delay: Duration.zero),
  aiAllowed: () => false,
  original: report,
);

void main() {
  group('saving an edit', () {
    test('a new description is stored with its history entry (AC-20.1)', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      final after = repo.edit(
        demoResident,
        'R-2',
        _edited(before, description: ' The light flickers all night. '),
      );

      expect(after.description, 'The light flickers all night.');
      expect(after.status, ReportStatus.submitted);
      expect(after.submittedAt, before.submittedAt);
      expect(after.history, hasLength(before.history.length + 1));
      final entry = after.history.last;
      expect(entry.kind, HistoryKind.edited);
      expect(entry.actor, HistoryActor.resident);
      expect(entry.at, _now);
      final change = entry.changes.single;
      expect(change.field, EditField.description);
      expect(change.from, 'Streetlight off for three nights.');
      expect(change.to, 'The light flickers all night.');
    });

    test('one entry names every changed field with both values', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      final after = repo.edit(
        demoResident,
        'R-2',
        _edited(
          before,
          photos: [samplePhotos.first],
          category: ReportCategory.other,
          locationText: 'By the school',
          coordinates: '32.79000, 35.53000',
          streetOrArea: 'HaGalil Street',
        ),
      );
      final changes = {for (final c in after.history.last.changes) c.field: c};
      expect(changes.keys, {
        EditField.photos,
        EditField.category,
        EditField.location,
        EditField.position,
        EditField.streetOrArea,
      });
      expect(changes[EditField.category]!.from, 'streetlights');
      expect(changes[EditField.category]!.to, 'other');
      expect(changes[EditField.location]!.to, 'By the school');
      expect(changes[EditField.position]!.from, '32.7915, 35.5322');
      expect(changes[EditField.streetOrArea]!.to, 'HaGalil Street');
      expect(changes[EditField.photos]!.from, isNull);
    });

    test('saving without a change adds nothing to the history', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      final after = repo.edit(demoResident, 'R-2', _edited(before));
      expect(after.history, hasLength(before.history.length));
      expect(after.version, before.version);
    });

    test('the AI record of the submission is kept', () {
      final repo = _repo();
      final before = repo.reportFor(otherResident, 'R-5');
      final after = repo.edit(
        otherResident,
        'R-5',
        _edited(before, category: ReportCategory.other),
      );
      expect(after.ai.suggested, ReportCategory.damagedProperty);
      expect(after.ai.submittedCategory, ReportCategory.damagedProperty);
    });
  });

  group('refused edits', () {
    test('after review started the report keeps its values (AC-20.3)', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      repo.changeStatus(
        demoOperator,
        'R-2',
        seenVersion: before.version,
        to: ReportStatus.inReview,
      );
      expect(
        () => repo.edit(demoResident, 'R-2', _edited(before, description: 'x')),
        _refused(RepoError.invalidTransition),
      );
      expect(
        repo.reportFor(demoResident, 'R-2').description,
        before.description,
      );
    });

    test('required fields cannot be cleared (AC-20.4)', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      final noLocation = ReportDraft(
        submissionId: 'edit',
        photos: before.photos,
        category: before.category,
        locationText: ' ',
        coordinates: null,
        streetOrArea: before.streetOrArea,
        description: before.description,
        ai: const AiRecord(),
      );
      for (final draft in [
        noLocation,
        _edited(before, streetOrArea: ' '),
        _edited(before, photos: const []),
      ]) {
        expect(
          () => repo.edit(demoResident, 'R-2', draft),
          _refused(RepoError.invalidDraft),
        );
      }
      expect(repo.reportFor(demoResident, 'R-2').version, before.version);
    });

    test('nobody but the owner can edit', () {
      final repo = _repo();
      final before = repo.reportFor(demoResident, 'R-2');
      for (final user in [otherResident, demoOperator]) {
        expect(
          () => repo.edit(user, 'R-2', _edited(before, description: 'x')),
          _refused(RepoError.notAllowed),
        );
      }
    });

    test('an Operator who read the old text must look again', () {
      final repo = _repo();
      final seen = repo.reportFor(demoOperator, 'R-2').version;
      repo.edit(
        demoResident,
        'R-2',
        _edited(repo.reportFor(demoResident, 'R-2'), description: 'New text'),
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
    });
  });

  group('an edit and joined reports', () {
    test('the others keep their problem when the original becomes another', () {
      final repo = _repo();
      expect(repo.reportFor(demoOperator, 'R-9').duplicateOf, 'R-2');
      repo.edit(
        demoResident,
        'R-2',
        _edited(
          repo.reportFor(demoResident, 'R-2'),
          category: ReportCategory.other,
        ),
      );
      final other = repo.reportFor(demoOperator, 'R-9');
      expect(other.duplicateOf, isNull);
      expect(other.history.last.kind, HistoryKind.unlinked);
      expect(other.history.last.actor, HistoryActor.service);
    });

    test('a joined report that becomes another problem leaves the group', () {
      final repo = _repo();
      const neighbour = AppUser(
        id: 'U-3',
        email: '',
        displayName: 'Noor Khalil',
        role: UserRole.resident,
      );
      final after = repo.edit(
        neighbour,
        'R-9',
        _edited(
          repo.reportFor(neighbour, 'R-9'),
          streetOrArea: 'HaGalil Street',
        ),
      );
      expect(after.duplicateOf, isNull);
      expect(after.history.map((h) => h.kind), [
        HistoryKind.created,
        HistoryKind.edited,
        HistoryKind.unlinked,
      ]);
    });

    test('correcting only the description leaves the group as it was', () {
      final repo = _repo();
      repo.edit(
        demoResident,
        'R-2',
        _edited(repo.reportFor(demoResident, 'R-2'), description: 'New text'),
      );
      expect(repo.reportFor(demoOperator, 'R-9').duplicateOf, 'R-2');
    });

    test('a link an Operator made across categories survives an edit', () {
      final repo = _repo();
      repo.linkDuplicate(demoOperator, 'R-5', originalId: 'R-4');
      final after = repo.edit(
        otherResident,
        'R-5',
        _edited(
          repo.reportFor(otherResident, 'R-5'),
          category: ReportCategory.other,
        ),
      );
      expect(after.duplicateOf, 'R-4');
    });
  });

  test('an edit entry survives the trip through JSON', () {
    final entry = HistoryEntry(
      kind: HistoryKind.edited,
      actor: HistoryActor.resident,
      at: _now,
      changes: const [
        FieldChange(EditField.description, from: 'a', to: 'b'),
        FieldChange(EditField.photos),
      ],
    );
    final back = historyFromJson(historyToJson(entry));
    expect(back.changes.map((c) => c.field), [
      EditField.description,
      EditField.photos,
    ]);
    expect(back.changes.first.from, 'a');
    expect(back.changes.first.to, 'b');
  });

  group('the form in edit mode', () {
    final report = seedReports(_now).firstWhere((r) => r.id == 'R-2');

    test('starts with the report and nothing to save', () {
      final form = _form(report);
      expect(form.photos.single.id, 'P-light');
      expect(form.category, report.category);
      expect(form.typedLocation, report.locationText);
      expect(form.coordinates, report.coordinates);
      expect(form.streetOrArea, report.streetOrArea);
      expect(form.description, report.description);
      expect(form.hasUnsentContent, isFalse);
    });

    test('knows when something changed and when it was put back', () {
      final form = _form(report);
      form.setDescription('Other text');
      expect(form.hasUnsentContent, isTrue);
      form.setDescription('${report.description} ');
      expect(form.hasUnsentContent, isFalse);
    });

    test('replacing the first photo keeps the category and asks no AI', () {
      final form = _form(report);
      form.replacePhoto(0, samplePhotos.first);
      expect(form.category, report.category);
      expect(form.aiPhase, AiPhase.idle);
      expect(form.analyses, 0);
      expect(form.hasUnsentContent, isTrue);
    });
  });

  test('the list of changes ignores spaces around a text', () {
    final report = seedReports(_now).firstWhere((r) => r.id == 'R-2');
    expect(
      editedFields(report, _edited(report, streetOrArea: ' Herzl Street ')),
      isEmpty,
    );
  });
}
