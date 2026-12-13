import 'package:fixmycity/crm/crm_data.dart';
import 'package:fixmycity/data/report_json.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/domain/service_area.dart';
import 'package:flutter_test/flutter_test.dart';

const _village = ServiceArea(
  id: 'village',
  name: 'Village',
  minLat: 32.90,
  maxLat: 32.91,
  minLng: 35.30,
  maxLng: 35.31,
);

Report _at(String coordinates) {
  final b = seedReports(DateTime(2026, 12, 3)).first;
  return Report(
    id: b.id,
    ownerId: b.ownerId,
    ownerName: b.ownerName,
    photos: b.photos,
    category: b.category,
    locationText: b.locationText,
    coordinates: coordinates,
    streetOrArea: b.streetOrArea,
    description: b.description,
    status: b.status,
    submittedAt: b.submittedAt,
    history: b.history,
    ai: b.ai,
  );
}

void main() {
  test('the demo Operator manages Tiberias', () {
    expect(areaOf(demoOperator).id, 'tiberias');
  });

  test('an account with no or an unknown area falls back to the demo area', () {
    expect(areaOf(null).id, tiberiasArea.id);
    expect(areaOf(demoResident).id, tiberiasArea.id);
  });

  test('a report beyond the settlement border is not on its map', () {
    final inTiberias = _at('32.7940, 35.5310');
    expect(isOnMap(inTiberias, tiberiasArea), isTrue);
    expect(isOnMap(inTiberias, _village), isFalse);
    expect(isOnMap(_at('32.905, 35.305'), _village), isTrue);
    expect(unplacedCount([inTiberias], _village), 1);
  });

  test('the managed area travels with the account', () {
    final back = userFromJson(userToJson(demoOperator));
    expect(back.areaId, 'tiberias');
    expect(back.copyWith(displayName: 'X').areaId, 'tiberias');
  });

  test('MVP: a report is accepted only inside Tiberias', () {
    ReportDraft draft(String c) => ReportDraft(
      submissionId: 's',
      photos: [samplePhotos.first],
      category: ReportCategory.roadAndPotholes,
      locationText: null,
      coordinates: c,
      streetOrArea: 'Ha-Yarden Street',
      description: '',
      ai: const AiRecord(),
    );
    expect(validateDraft(draft('32.7959, 35.5300')), isEmpty);
    expect(
      validateDraft(draft('31.7683, 35.2137')),
      contains(DraftField.location),
    );
  });
}
