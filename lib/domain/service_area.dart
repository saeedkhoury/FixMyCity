/// The settlement an Operator manages. Areas are defined here, in code, by
/// the developer only: there is no screen or API that edits them, so a
/// municipal employee cannot change which area an account sees. Each
/// Operator account names one area through `AppUser.areaId`.
library;

import 'models.dart';

class ServiceArea {
  const ServiceArea({
    required this.id,
    required this.name,
    required this.minLat,
    required this.maxLat,
    required this.minLng,
    required this.maxLng,
  });

  final String id;
  final String name;

  /// The border of the settlement as a box; the map shows nothing outside it.
  final double minLat;
  final double maxLat;
  final double minLng;
  final double maxLng;

  bool contains(double lat, double lng) =>
      lat >= minLat && lat <= maxLat && lng >= minLng && lng <= maxLng;
}

/// Tiberias, where the demo data lives.
const ServiceArea tiberiasArea = ServiceArea(
  id: 'tiberias',
  name: 'Tiberias',
  minLat: 32.776,
  maxLat: 32.812,
  minLng: 35.512,
  maxLng: 35.552,
);

/// Every settlement the system serves. To onboard a new mayor or village,
/// add its border here and set `areaId` on that Operator's account.
const List<ServiceArea> serviceAreas = [tiberiasArea];

/// True when a position lies in a settlement the system serves.
bool isServedPosition(double lat, double lng) =>
    serviceAreas.any((a) => a.contains(lat, lng));

/// The area of [user]; an account with no (or an unknown) area gets the
/// demo area, so the map is never empty by accident.
ServiceArea areaOf(AppUser? user) {
  final id = user?.areaId;
  for (final a in serviceAreas) {
    if (a.id == id) return a;
  }
  return tiberiasArea;
}

/// A position as stored with a report. Five decimals are about one metre.
String formatPosition(double lat, double lng) =>
    '${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}';

/// Reads a stored position; null when there is none or it is not valid.
({double lat, double lng})? parsePosition(String? stored) {
  final parts = (stored ?? '').split(',');
  if (parts.length != 2) return null;
  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());
  if (lat == null || lng == null) return null;
  if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return null;
  return (lat: lat, lng: lng);
}
