/// Business rules from PRD v1.2, kept free of UI code so they can be tested.
library;

import 'models.dart';
import 'service_area.dart';

const int maxPhotos = 3; // FR-09
const int maxTextLength = 500; // FR-16, FR-47, FR-48, FR-70
const int minDisplayName = 2; // FR-01, FR-06 (provisional)
const int maxDisplayName = 40;
const int minPassword = 8;
const int maxAiAnalyses = 2; // FR-28
const int maxStreetLength = 100; // public street or area (FR-68)
const int maxLocationLength = 200; // typed location (FR-15)
const int maxCoordinatesLength = 40;
const Duration aiTimeLimit = Duration(seconds: 10); // FR-28

/// Allowed Operator transitions (FR-46). Final statuses have none (FR-49).
/// In Review to Duplicate is Should (FR-55) and not part of the MVP.
const Map<ReportStatus, List<ReportStatus>> allowedTransitions = {
  ReportStatus.submitted: [ReportStatus.inReview],
  ReportStatus.inReview: [
    ReportStatus.inProgress,
    ReportStatus.resolved,
    ReportStatus.rejected,
  ],
  ReportStatus.inProgress: [ReportStatus.resolved, ReportStatus.rejected],
};

List<ReportStatus> nextStatuses(ReportStatus current) =>
    allowedTransitions[current] ?? const [];

bool isFinal(ReportStatus status) => nextStatuses(status).isEmpty;

bool canTransition(ReportStatus from, ReportStatus to) =>
    nextStatuses(from).contains(to);

/// The status of the problem [report] was joined to, which its owner follows
/// (FR-55). Null for a report of its own, and for one that is finished itself.
ReportStatus? followedStatus(Report report) =>
    isFinal(report.status) ? null : report.original?.status;

/// True when the text has at least one character that is not a space.
bool hasText(String? value) => value != null && value.trim().isNotEmpty;

/// Fields of the New Report form that can be missing (FR-17).
enum DraftField { photo, category, location, streetOrArea, description }

/// Returns every missing or invalid field, so each can be named next to it.
Set<DraftField> validateDraft(ReportDraft draft) {
  final missing = <DraftField>{};
  if (draft.photos.isEmpty || draft.photos.length > maxPhotos) {
    missing.add(DraftField.photo);
  }
  if (draft.category == null) missing.add(DraftField.category);
  final location = draft.locationText ?? '';
  final coordinates = draft.coordinates ?? '';
  if ((draft.coordinates == null && !hasText(location)) ||
      location.length > maxLocationLength ||
      coordinates.length > maxCoordinatesLength ||
      _outsideServiceArea(coordinates)) {
    missing.add(DraftField.location);
  }
  if (!hasText(draft.streetOrArea) ||
      draft.streetOrArea.length > maxStreetLength) {
    missing.add(DraftField.streetOrArea);
  }
  if (draft.description.length > maxTextLength) {
    missing.add(DraftField.description);
  }
  return missing;
}

/// MVP: reports are accepted only inside the served settlement (Tiberias).
/// A detected position that parses and lies outside it is refused; text
/// without a readable position is left to the other location checks.
bool _outsideServiceArea(String coordinates) {
  final parts = coordinates.split(',');
  if (parts.length != 2) return false;
  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());
  if (lat == null || lng == null) return false;
  return !serviceAreas.any((a) => a.contains(lat, lng));
}

/// Errors for the account forms (FR-01, FR-02, FR-06).
enum AccountError {
  displayNameLength,
  emailFormat,
  emailTaken,
  passwordLength,
  wrongCredentials,
}

final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

bool isValidEmail(String email) => _emailPattern.hasMatch(email.trim());

bool isValidDisplayName(String name) {
  final length = name.trim().length;
  return length >= minDisplayName && length <= maxDisplayName;
}
