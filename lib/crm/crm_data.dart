/// Numbers and positions the CRM pages show, all derived from the real
/// reports the Operator can see (nothing is invented).
library;

import '../domain/models.dart';
import '../domain/service_area.dart';

/// A point on the city map.
class GeoPoint {
  const GeoPoint(this.lat, this.lng);
  final double lat;
  final double lng;
}

/// The report's detected position, or null when it has none (or an invalid
/// one). Nothing is guessed: a report without GPS is not drawn on the map.
GeoPoint? reportPoint(Report r) {
  final c = r.coordinates;
  if (c == null) return null;
  final parts = c.split(',');
  if (parts.length != 2) return null;
  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());
  if (lat == null || lng == null) return null;
  if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return null;
  return GeoPoint(lat, lng);
}

/// True when the report has a valid position inside the [area] border.
bool isOnMap(Report r, [ServiceArea area = tiberiasArea]) {
  final p = reportPoint(r);
  return p != null && area.contains(p.lat, p.lng);
}

/// Reports that cannot be drawn: no GPS position, or outside the [area].
int unplacedCount(List<Report> reports, [ServiceArea area = tiberiasArea]) =>
    reports.where((r) => !isOnMap(r, area)).length;

/// How alike two reports look: same category and street, close in time.
/// A hint for the Operator, not a verdict.
int similarityPercent(Report a, Report b) {
  var score = 0;
  if (a.category == b.category) score += 50;
  final sa = a.streetOrArea.toLowerCase().trim();
  final sb = b.streetOrArea.toLowerCase().trim();
  if (sa.isNotEmpty && (sa.contains(sb) || sb.contains(sa))) score += 30;
  final days = a.submittedAt.difference(b.submittedAt).inDays.abs();
  score += (20 - days * 4).clamp(0, 20);
  return score.clamp(0, 99);
}

/// One line of the "Recent Activity" feed.
class ActivityEvent {
  const ActivityEvent({required this.report, required this.entry});
  final Report report;
  final HistoryEntry entry;
}

/// The newest history entries across all reports.
List<ActivityEvent> recentActivity(List<Report> reports, {int limit = 6}) {
  final events = [
    for (final r in reports)
      for (final e in r.history) ActivityEvent(report: r, entry: e),
  ]..sort((a, b) => b.entry.at.compareTo(a.entry.at));
  return events.take(limit).toList();
}

int countStatus(List<Report> reports, ReportStatus status) =>
    reports.where((r) => r.status == status).length;

/// Reports that were joined to another one.
int duplicateReportCount(List<Report> reports) =>
    reports.where((r) => r.isDuplicate).length;

/// Originals that have at least one duplicate.
int duplicateIssueCount(List<Report> reports) => reports
    .where((r) => r.duplicateOf != null)
    .map((r) => r.duplicateOf)
    .toSet()
    .length;

/// A report that looks like another one, with how alike they look.
class Match {
  const Match(this.report, this.percent);
  final Report report;
  final int percent;
}

/// Roots (reports that are not duplicates) that [r] may be a duplicate of:
/// same category and similarity of at least [minPercent]. A report that
/// already has duplicates, or is one, has no matches to offer.
List<Match> potentialMatches(
  List<Report> all,
  Report r, {
  int minPercent = 70,
}) {
  if (r.isDuplicate || r.duplicateCount > 0) return const [];
  return [
    for (final o in all)
      if (o.id != r.id &&
          !o.isDuplicate &&
          o.category == r.category &&
          similarityPercent(r, o) >= minPercent)
        Match(o, similarityPercent(r, o)),
  ]..sort((a, b) => b.percent.compareTo(a.percent));
}

/// Reports not yet linked that look like [original]: offered when managing
/// its duplicates.
List<Match> suggestedDuplicates(
  List<Report> all,
  Report original, {
  int minPercent = 70,
}) => [
  for (final o in all)
    if (o.id != original.id &&
        !o.isDuplicate &&
        o.duplicateCount == 0 &&
        o.category == original.category &&
        similarityPercent(original, o) >= minPercent)
      Match(o, similarityPercent(original, o)),
]..sort((a, b) => b.percent.compareTo(a.percent));
