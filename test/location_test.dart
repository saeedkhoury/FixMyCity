import 'dart:async';

import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/location_service.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/state/app_state.dart';
import 'package:fixmycity/ui/screens/new_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';

/// A phone whose answers the test chooses.
class _Phone extends GeolocatorPlatform {
  _Phone({
    this.on = true,
    this.permission = LocationPermission.whileInUse,
    this.answer = LocationPermission.whileInUse,
    this.position,
  });

  final bool on;
  final LocationPermission permission;
  final LocationPermission answer;
  final Future<Position> Function()? position;
  int asked = 0;
  int located = 0;

  @override
  Future<bool> isLocationServiceEnabled() async => on;
  @override
  Future<LocationPermission> checkPermission() async => permission;
  @override
  Future<LocationPermission> requestPermission() async {
    asked++;
    return answer;
  }

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) {
    located++;
    return position!();
  }
}

Position _at(double lat, double lng) => Position(
  latitude: lat,
  longitude: lng,
  timestamp: DateTime(2026, 12, 3),
  accuracy: 5,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

Future<LocationOutcome> _ask(_Phone phone) => DeviceLocationService(
  platform: phone,
  timeLimit: const Duration(milliseconds: 50),
).current();

class _Fixed implements LocationService {
  _Fixed(this.outcome);
  final LocationOutcome outcome;
  @override
  Future<LocationOutcome> current() async => outcome;
}

void main() {
  group('the device position (FR-14)', () {
    test('a position is returned with five decimals', () async {
      final phone = _Phone(position: () async => _at(32.7912345, 35.5));
      final found = await _ask(phone);
      expect(found.coordinates, '32.79123, 35.50000');
      expect(found.problem, isNull);
      expect(found.street, isNull, reason: 'no address lookup yet (OQ-04)');
      expect(phone.asked, 0, reason: 'access was already given');
    });

    test('access is asked for once and a refusal is respected', () async {
      final phone = _Phone(
        permission: LocationPermission.denied,
        answer: LocationPermission.denied,
      );
      expect((await _ask(phone)).problem, LocationProblem.denied);
      expect(phone.asked, 1);
      expect(phone.located, 0);
    });

    test('a permanent refusal is not asked about again', () async {
      final phone = _Phone(permission: LocationPermission.deniedForever);
      expect((await _ask(phone)).problem, LocationProblem.denied);
      expect(phone.asked, 0);
    });

    test('no answer in time ends in manual entry (AC-07.2)', () async {
      final phone = _Phone(position: () => Completer<Position>().future);
      expect((await _ask(phone)).problem, LocationProblem.unavailable);
    });

    test('location switched off or not supported is not a crash', () async {
      expect(
        (await _ask(_Phone(on: false))).problem,
        LocationProblem.unavailable,
      );
      final broken = _Phone(position: () => throw UnsupportedError('web'));
      expect((await _ask(broken)).problem, LocationProblem.unavailable);
    });

    test('the limit is 10 seconds', () {
      expect(DeviceLocationService().timeLimit, const Duration(seconds: 10));
    });
  });

  test('the app on a phone uses the real position, tests the demo one', () {
    final demo = createDemoState();
    expect(demo.location, isA<SimulatedLocationService>());
    demo.setUseDemoPosition(false);
    expect(demo.location, isA<DeviceLocationService>());
    final real = createRemoteState(Uri.parse('http://127.0.0.1:1'));
    addTearDown(real.gateway.dispose);
    expect(real.useDemoPosition, isFalse);
  });

  group('the New Report form', () {
    Future<AppState> open(
      WidgetTester tester,
      LocationOutcome outcome, {
      AppLanguage language = AppLanguage.en,
    }) async {
      tester.view.physicalSize = const Size(320 * 3, 4000 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final base = createDemoState();
      final state = AppState(
        gateway: base.gateway,
        auth: base.auth,
        ai: base.ai,
        deviceLocation: _Fixed(outcome),
        useDemoPosition: false,
        language: language,
      )..signedIn(demoResident);
      await tester.pumpWidget(FixMyCityApp(state: state));
      await tester.pumpAndSettle();
      unawaited(
        tester
            .state<NavigatorState>(find.byType(Navigator).first)
            .push(
              MaterialPageRoute<void>(builder: (_) => const NewReportScreen()),
            ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(state.strings.t('new.useCurrent')));
      await tester.pumpAndSettle();
      return state;
    }

    testWidgets('a real position is attached; the street is typed', (
      tester,
    ) async {
      final state = await open(
        tester,
        const LocationOutcome.found(32.79, 35.53),
      );
      expect(find.text(state.strings.t('new.detected')), findsOne);
      expect(find.text(state.strings.t('new.streetHint')), findsOne);
      expect(find.text(state.strings.t('new.streetHintAuto')), findsNothing);
    });

    for (final language in AppLanguage.values) {
      for (final (outcome, key) in [
        (
          const LocationOutcome.failed(LocationProblem.denied),
          'new.locationDenied',
        ),
        (
          const LocationOutcome.failed(LocationProblem.unavailable),
          'new.locationUnavailable',
        ),
        (const LocationOutcome.found(32.08, 34.78), 'new.locationOutside'),
      ]) {
        testWidgets('$key is explained, manual entry stays '
            '(${language.name})', (tester) async {
          final state = await open(tester, outcome, language: language);
          final s = state.strings;
          expect(find.text(s.t(key)), findsOne);
          expect(find.text(s.t('new.detected')), findsNothing);
          expect(find.text(s.t('new.enterManually')), findsOne);
          expect(find.text(s.t('new.useCurrent')), findsOne);
        });
      }
    }
  });

  test('a position without a street leaves the street to be typed', () {
    final draft = ReportDraft(
      submissionId: 's',
      photos: [samplePhotos.first],
      category: ReportCategory.sidewalks,
      locationText: null,
      coordinates: const LocationOutcome.found(32.79, 35.53).coordinates,
      streetOrArea: '',
      description: '',
      ai: const AiRecord(),
    );
    expect(validateDraft(draft), {DraftField.streetOrArea});
  });
}
