/// Where the device is, asked only when the Resident presses "Use current
/// location" (FR-14). [DeviceLocationService] asks the phone;
/// [SimulatedLocationService] always answers with the same place in Tiberias,
/// for tests and for demonstrations held somewhere else.
library;

import 'dart:async';

import 'package:geolocator/geolocator.dart';

const Duration locationTimeLimit = Duration(seconds: 10); // FR-14

/// Why there is no position; both end in manual entry (AC-07.1, AC-07.2).
enum LocationProblem {
  /// The Resident refused location access for this app.
  denied,

  /// Location is off, no position within the time limit, or not supported.
  unavailable,
}

/// A position, or the reason why there is none.
class LocationOutcome {
  const LocationOutcome.found(
    double this.latitude,
    double this.longitude, {
    this.street,
  }) : problem = null;

  const LocationOutcome.failed(LocationProblem this.problem)
    : latitude = null,
      longitude = null,
      street = null;

  final double? latitude;
  final double? longitude;

  /// The street at the position, when an address lookup knows it (FR-68). The
  /// real lookup service is not chosen yet (OQ-04), so a real position has
  /// none and the Resident types the street.
  final String? street;
  final LocationProblem? problem;

  /// As stored with the report. Five decimals are about one metre.
  String? get coordinates => latitude == null || longitude == null
      ? null
      : '${latitude!.toStringAsFixed(5)}, ${longitude!.toStringAsFixed(5)}';
}

abstract class LocationService {
  Future<LocationOutcome> current();
}

class DeviceLocationService implements LocationService {
  DeviceLocationService({this._platform, this.timeLimit = locationTimeLimit});

  final GeolocatorPlatform? _platform;
  final Duration timeLimit;

  @override
  Future<LocationOutcome> current() async {
    const denied = LocationOutcome.failed(LocationProblem.denied);
    const unavailable = LocationOutcome.failed(LocationProblem.unavailable);
    final platform = _platform ?? GeolocatorPlatform.instance;
    try {
      if (!await platform.isLocationServiceEnabled()) return unavailable;
      var permission = await platform.checkPermission();
      if (permission == LocationPermission.denied) {
        // The answer may take the Resident a while: no time limit here.
        permission = await platform.requestPermission();
      }
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return denied;
      }
      final position = await platform
          .getCurrentPosition(
            locationSettings: LocationSettings(timeLimit: timeLimit),
          )
          .timeout(timeLimit);
      return LocationOutcome.found(position.latitude, position.longitude);
    } on PermissionDeniedException {
      return denied;
    } on Object {
      // Time limit, location switched off meanwhile, or no location support
      // (for example a web page that was not opened over a secure address).
      return unavailable;
    }
  }
}

class SimulatedLocationService implements LocationService {
  const SimulatedLocationService({
    this.delay = const Duration(milliseconds: 900),
  });

  final Duration delay;

  @override
  Future<LocationOutcome> current() => Future.delayed(
    delay,
    () =>
        const LocationOutcome.found(32.7959, 35.5300, street: 'HaGalil Street'),
  );
}
