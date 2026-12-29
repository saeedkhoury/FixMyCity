import 'dart:async';

import 'package:fixmycity/data/ai_service.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/state/new_report_controller.dart';
import 'package:flutter_test/flutter_test.dart';

/// An AI double whose answers the test releases one by one.
class _ManualAi implements AiService {
  final List<(ReportPhoto, Completer<AiOutcome>)> calls = [];

  @override
  Future<AiOutcome> suggestCategory(ReportPhoto photo) {
    final c = Completer<AiOutcome>();
    calls.add((photo, c));
    return c.future;
  }

  void answer(int index, ReportCategory? category) =>
      calls[index].$2.complete(AiOutcome(category));
}

final ReportPhoto _pothole = samplePhotos[0];
final ReportPhoto _light = samplePhotos[1];

void main() {
  late _ManualAi ai;
  late NewReportController form;
  var allowed = true;

  setUp(() {
    allowed = true;
    ai = _ManualAi();
    form = NewReportController(ai: ai, aiAllowed: () => allowed);
  });

  test('the first photo starts one analysis; others do not (FR-24)', () {
    form.addPhoto(_pothole);
    form.addPhoto(_light);
    expect(ai.calls, hasLength(1));
    expect(ai.calls.single.$1, _pothole);
    expect(form.aiPhase, AiPhase.running);
  });

  test('no analysis when AI is not allowed (FR-08, FR-23)', () {
    allowed = false;
    form.addPhoto(_pothole);
    expect(ai.calls, isEmpty);
  });

  test('a suggestion is not the category until accepted (FR-26)', () async {
    form.addPhoto(_pothole);
    ai.answer(0, ReportCategory.roadAndPotholes);
    await Future<void>.delayed(Duration.zero);
    expect(form.suggestion, ReportCategory.roadAndPotholes);
    expect(form.category, isNull);
    form.acceptSuggestion();
    expect(form.category, ReportCategory.roadAndPotholes);
    expect(form.toDraft().ai.accepted, isTrue);
  });

  test('a manual category is never replaced by a suggestion (FR-26)', () async {
    form.addPhoto(_pothole);
    form.selectCategory(ReportCategory.sidewalks);
    ai.answer(0, ReportCategory.roadAndPotholes);
    await Future<void>.delayed(Duration.zero);
    expect(form.category, ReportCategory.sidewalks);
    expect(form.suggestion, ReportCategory.roadAndPotholes);
  });

  test(
    'no suggestion offers one retry, at most two analyses (FR-28)',
    () async {
      form.addPhoto(_pothole);
      ai.answer(0, null);
      await Future<void>.delayed(Duration.zero);
      expect(form.aiPhase, AiPhase.none);
      expect(form.canRetryAi, isTrue);
      form.retryAi();
      ai.answer(1, null);
      await Future<void>.delayed(Duration.zero);
      expect(form.analyses, maxAiAnalyses);
      expect(form.canRetryAi, isFalse);
    },
  );

  test('replacing the first photo clears an accepted category and discards '
      'a late result (FR-30, DP-02)', () async {
    form.addPhoto(_pothole);
    ai.answer(0, ReportCategory.roadAndPotholes);
    await Future<void>.delayed(Duration.zero);
    form.acceptSuggestion();
    form.replacePhoto(0, _light);
    expect(form.category, isNull);
    expect(form.suggestion, isNull);
    expect(ai.calls, hasLength(1), reason: 'second analysis only on request');
    expect(form.canRetryAi, isTrue);
  });

  test('a result for an earlier photo is discarded (FR-30)', () async {
    form.addPhoto(_pothole);
    form.removePhoto(0);
    ai.answer(0, ReportCategory.roadAndPotholes);
    await Future<void>.delayed(Duration.zero);
    expect(form.suggestion, isNull);
  });

  test('validation names the missing items and keeps the data (FR-17)', () {
    form.setDescription('Kept text');
    expect(form.validate(), isFalse);
    expect(form.errors, contains(DraftField.photo));
    expect(form.description, 'Kept text');
  });

  test('a detected position fills the public street (FR-68)', () {
    form.useDetectedPosition('32.1, 35.2', 'HaGalil Street');
    expect(form.streetOrArea, 'HaGalil Street');
    expect(form.streetFromPosition, isTrue);
  });

  test('a detected position can be removed again (FR-14, FR-15)', () {
    form.setLocation(text: 'Behind the school', coordinates: form.coordinates);
    form.useDetectedPosition('32.1, 35.2', 'HaGalil Street');
    form.clearDetectedPosition();
    expect(form.coordinates, isNull);
    expect(form.streetOrArea, isEmpty);
    expect(form.typedLocation, 'Behind the school');
  });

  test('a street the Resident typed survives removing the position', () {
    form.setStreetOrArea('Herzl Street');
    form.useDetectedPosition('32.1, 35.2', 'HaGalil Street');
    form.clearDetectedPosition();
    expect(form.streetOrArea, 'Herzl Street');
  });

  test('only real entries count as unsent content (AC-13.5)', () {
    expect(form.hasUnsentContent, isFalse);
    form.setDescription('   ');
    form.setStreetOrArea('  ');
    expect(form.hasUnsentContent, isFalse, reason: 'spaces are not content');
    form.setDescription('Broken pavement');
    expect(form.hasUnsentContent, isTrue);
  });

  test('a photo, a category or a location is unsent content (AC-13.5)', () {
    form.addPhoto(_pothole);
    expect(form.hasUnsentContent, isTrue);
    form.removePhoto(0);
    expect(form.hasUnsentContent, isFalse);
    form.selectCategory(ReportCategory.sidewalks);
    expect(form.hasUnsentContent, isTrue);

    final other = NewReportController(ai: ai, aiAllowed: () => allowed);
    other.setLocation(
      text: 'Behind the school',
      coordinates: other.coordinates,
    );
    expect(other.hasUnsentContent, isTrue);
  });

  test('an AI result after the form is closed is ignored', () async {
    form.addPhoto(_pothole);
    form.dispose();
    ai.answer(0, ReportCategory.roadAndPotholes);
    await Future<void>.delayed(Duration.zero); // must not throw
  });

  test('a fourth photo cannot be added (FR-10)', () {
    allowed = false;
    for (var i = 0; i < 4; i++) {
      form.addPhoto(_pothole);
    }
    expect(form.photos, hasLength(maxPhotos));
  });

  group('joining an existing problem (duplicates)', () {
    test('the chosen problem goes into the draft', () {
      form.setDuplicateOf('R-4');
      expect(form.duplicateOf, 'R-4');
      expect(form.toDraft().duplicateOf, 'R-4');
    });

    test('choosing "a different problem" clears it', () {
      form.setDuplicateOf('R-4');
      form.setDuplicateOf(null);
      expect(form.toDraft().duplicateOf, isNull);
    });

    test('a new AI category drops the link of the old category', () async {
      form.addPhoto(_pothole);
      ai.answer(0, ReportCategory.roadAndPotholes);
      await Future<void>.delayed(Duration.zero);
      form.acceptSuggestion();
      form.setDuplicateOf('R-4');
      form.replacePhoto(0, _light);
      form.retryAi();
      ai.answer(1, ReportCategory.streetlights);
      await Future<void>.delayed(Duration.zero);
      form.acceptSuggestion();
      expect(form.category, ReportCategory.streetlights);
      expect(form.duplicateOf, isNull);
      expect(form.toDraft().duplicateOf, isNull);
    });

    test('returning to the same category and street keeps the answer', () {
      form.selectCategory(ReportCategory.sidewalks);
      form.setStreetOrArea('Herzl');
      form.setDuplicateOf('R-4');
      form.setStreetOrArea('Herzl 5');
      expect(form.duplicateOf, isNull);
      form.setStreetOrArea('Herzl');
      expect(form.duplicateOf, 'R-4');
    });

    test('changing the category or street drops a stale link', () {
      form.setDuplicateOf('R-4');
      form.selectCategory(ReportCategory.sidewalks);
      expect(form.duplicateOf, isNull);
      form.setDuplicateOf('R-4');
      form.setStreetOrArea('Another street');
      expect(form.duplicateOf, isNull);
    });
  });
}
