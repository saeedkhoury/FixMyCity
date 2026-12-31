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

/// True when nobody has to act on a problem any more. A Resolved original
/// settles it for everyone who joined. A Rejected one says something about
/// that report only, so joined reports that are still open keep it open.
bool isProblemFinished(IssueGroup group) =>
    isFinal(group.original.status) &&
    (group.original.status == ReportStatus.resolved ||
        group.duplicates.every((d) => isFinal(d.status)));

bool canTransition(ReportStatus from, ReportStatus to) =>
    nextStatuses(from).contains(to);

/// The status of the problem [report] was joined to, which its owner follows
/// (FR-55). Null for a report of its own, and for one that is finished itself.
ReportStatus? followedStatus(Report report) =>
    isFinal(report.status) ? null : report.original?.status;

/// True when the text has at least one character that is not a space.
bool hasText(String? value) => value != null && value.trim().isNotEmpty;

/// Words that name the kind of road, not which road, in the app's languages.
const Set<String> _roadWords = {
  ...{'street', 'st', 'str', 'road', 'rd', 'avenue', 'ave'},
  ...{'boulevard', 'blvd', 'lane', 'ln'},
  ...{'רחוב', 'רח', 'דרך', 'שדרות', 'שד'},
  ...{'شارع', 'طريق', 'جادة'},
};

final RegExp _wordBreak = RegExp(r'[^\p{L}\p{N}]+', unicode: true);
final RegExp _hasLetter = RegExp(r'\p{L}', unicode: true);

Set<String> _streetWords(String value) => value
    .toLowerCase()
    .split(_wordBreak)
    .where((w) => w.isNotEmpty && !_roadWords.contains(w))
    .toSet();

/// True when two typed streets can be the same place: every word of one is a
/// word of the other ("Herzl" and "Herzl St. 5", not "Herzl 5" and
/// "Herzl 50"). Whole words only, and a number or a one or two letter word is
/// not enough. It does not translate: "Herzl" and "הרצל" do not match.
bool isSameStreet(String a, String b) {
  final first = _streetWords(a);
  final second = _streetWords(b);
  final shared = first.intersection(second);
  if (!shared.any(_hasLetter.hasMatch)) return false;
  if (shared.length == first.length && shared.length == second.length) {
    return true;
  }
  final contained =
      shared.length == first.length || shared.length == second.length;
  return contained && shared.any((w) => w.length > 2 && _hasLetter.hasMatch(w));
}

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

/// The text without spaces around it, or null when nothing is left.
String? cleanText(String? value) => hasText(value) ? value!.trim() : null;

/// What an edit changes (FR-39): every field whose value in [after] differs
/// from [before], with both values. Empty when nothing really changed.
List<FieldChange> editedFields(Report before, ReportDraft after) {
  final changes = <FieldChange>[];
  final oldPhotos = [for (final p in before.photos) p.id];
  final newPhotos = [for (final p in after.photos) p.id];
  // The order counts: the first photo is the one people see first.
  if (oldPhotos.join('|') != newPhotos.join('|')) {
    changes.add(const FieldChange(EditField.photos));
  }
  void compare(EditField field, String? from, String? to) {
    if (from != to) changes.add(FieldChange(field, from: from, to: to));
  }

  compare(EditField.category, before.category.name, after.category?.name);
  compare(
    EditField.location,
    cleanText(before.locationText),
    cleanText(after.locationText),
  );
  compare(EditField.position, before.coordinates, after.coordinates);
  compare(
    EditField.streetOrArea,
    cleanText(before.streetOrArea),
    cleanText(after.streetOrArea),
  );
  compare(
    EditField.description,
    cleanText(before.description),
    cleanText(after.description),
  );
  return changes;
}

/// True when two reports can be about one problem: same category and street.
bool isSameProblem(Report a, Report b) =>
    a.category == b.category && isSameStreet(a.streetOrArea, b.streetOrArea);

/// MVP: reports are accepted only inside the served settlement (Tiberias).
/// A detected position that parses and lies outside it is refused; text
/// without a readable position is left to the other location checks.
bool _outsideServiceArea(String coordinates) {
  final parts = coordinates.split(',');
  if (parts.length != 2) return false;
  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());
  if (lat == null || lng == null) return false;
  return !isServedPosition(lat, lng);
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
