/// Core domain types for the FixMyCity MVP (PRD v1.2, sections 8 and 11).
library;

/// The six report categories (FR-13).
enum ReportCategory {
  roadAndPotholes,
  streetlights,
  sidewalks,
  wasteAndDumping,
  damagedProperty,
  other,
}

/// Report statuses (PRD glossary). Duplicate is a Should feature and is
/// listed so stored data stays readable; the MVP never sets it.
enum ReportStatus {
  submitted,
  inReview,
  inProgress,
  resolved,
  rejected,
  duplicate,
  withdrawn,
}

enum UserRole { resident, operator }

/// Who made a history entry (FR-58).
/// [service]: the app itself, when no person made the change.
enum HistoryActor { resident, operator, service }

/// What a history entry records.
enum HistoryKind {
  created,
  statusChange,
  hidden,
  shown,
  linked,
  unlinked,
  edited,
}

/// What an owner can change in a Submitted report (FR-39). [location] is the
/// typed text, [position] the coordinates.
enum EditField {
  photos,
  category,
  location,
  position,
  streetOrArea,
  description,
}

/// One changed field of an edit, with its previous and new value. A category
/// is stored by name; [EditField.photos] has no values, because a replaced
/// photo is not kept.
class FieldChange {
  const FieldChange(this.field, {this.from, this.to});

  final EditField field;
  final String? from;
  final String? to;
}

/// A report photo: either a synthetic sample (drawn, no image stored) or a
/// real photo uploaded to the demo server, reachable at [url].
class ReportPhoto {
  const ReportPhoto({
    required this.id,
    required this.scene,
    required this.aiCategory,
    this.url,
  });

  /// An uploaded photo. The simulated AI cannot classify it, so it returns
  /// "No Suggestion" and the Resident chooses the category (FR-29).
  const ReportPhoto.uploaded({required this.id, required String this.url})
    : scene = ReportCategory.other,
      aiCategory = null;

  final String id;

  /// Which illustrated scene a sample photo shows.
  final ReportCategory scene;

  /// What the simulated AI returns for this photo; null means "No Suggestion".
  final ReportCategory? aiCategory;

  /// Server path of an uploaded photo, for example `/api/photos/P-1`.
  final String? url;

  bool get isUploaded => url != null;
}

class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    this.areaId,
  });

  final String id;
  final String email;
  final String displayName;
  final UserRole role;

  /// The settlement an Operator manages (see service_area.dart).
  final String? areaId;

  AppUser copyWith({String? displayName}) => AppUser(
    id: id,
    email: email,
    displayName: displayName ?? this.displayName,
    role: role,
    areaId: areaId,
  );
}

class HistoryEntry {
  const HistoryEntry({
    required this.kind,
    required this.actor,
    required this.at,
    this.from,
    this.to,
    this.note,
    this.reason,
    this.changes = const [],
  });

  final HistoryKind kind;
  final HistoryActor actor;
  final DateTime at;
  final ReportStatus? from;
  final ReportStatus? to;
  final String? note;
  final String? reason;

  /// The changed fields of an [HistoryKind.edited] entry, else empty.
  final List<FieldChange> changes;
}

/// What the AI suggested and what the Resident did with it (FR-32).
class AiRecord {
  const AiRecord({
    this.suggested,
    this.suggestedAt,
    this.accepted = false,
    this.submittedCategory,
  });

  final ReportCategory? suggested;
  final DateTime? suggestedAt;
  final bool accepted;
  final ReportCategory? submittedCategory;
}

class Report {
  const Report({
    required this.id,
    required this.ownerId,
    required this.ownerName,
    required this.photos,
    required this.category,
    required this.locationText,
    required this.streetOrArea,
    required this.description,
    required this.status,
    required this.submittedAt,
    required this.history,
    required this.ai,
    this.coordinates,
    this.positionFromMap = false,
    this.hidden = false,
    this.version = 1,
    this.duplicateOf,
    this.duplicateCount = 0,
    this.linked = const [],
  });

  final String id;
  final String ownerId;
  final String ownerName;
  final List<ReportPhoto> photos;
  final ReportCategory category;

  /// Typed location, or null when only a position was used.
  final String? locationText;
  final String? coordinates;

  /// The owner chose [coordinates] on the map (FR-21), instead of the device
  /// finding them (FR-14).
  final bool positionFromMap;
  final String streetOrArea;
  final String description;
  final ReportStatus status;
  final DateTime submittedAt;
  final List<HistoryEntry> history;
  final AiRecord ai;
  final bool hidden;

  /// Increases on every change; used to refuse stale Operator updates (FR-50).
  final int version;

  /// Id of the original report when the reporter said this is the same
  /// problem (always the root, never a duplicate itself). Null for an issue
  /// of its own.
  final String? duplicateOf;

  bool get isDuplicate => duplicateOf != null;

  /// The original this report was joined to, as its owner may see it (FR-55:
  /// status and category only); null for a report of its own.
  LinkedReport? get original {
    if (!isDuplicate) return null;
    for (final l in linked) {
      if (l.isOriginal) return l;
    }
    return null;
  }

  /// How many reports were joined to this one as the same problem. Counted
  /// by whoever can see them all (the server) and carried with the report,
  /// because a Resident's own list never holds other residents' reports.
  final int duplicateCount;

  /// Public minimum about the reports this one is linked to: its original
  /// (for a duplicate) or its duplicates (for an original).
  final List<LinkedReport> linked;

  Report withLinks({required int count, required List<LinkedReport> linked}) =>
      _copy(duplicateCount: count, linked: List.unmodifiable(linked));

  /// A copy joined to [originalId] (or standalone when null), with [entry]
  /// added to its history. Used when an Operator links or unlinks a report.
  Report withDuplicateOf(String? originalId, HistoryEntry entry) => _copy(
    duplicateOf: () => originalId,
    history: [...history, entry],
    version: version + 1,
  );

  /// A copy with the owner's new content and the [entry] that records it
  /// (FR-39). Status, submission time and AI record stay as submitted.
  Report withContent({
    required List<ReportPhoto> photos,
    required ReportCategory category,
    required String? locationText,
    required String? coordinates,
    required bool positionFromMap,
    required String streetOrArea,
    required String description,
    required HistoryEntry entry,
  }) => _copy(
    photos: List.unmodifiable(photos),
    category: category,
    locationText: () => locationText,
    coordinates: () => coordinates,
    positionFromMap: positionFromMap,
    streetOrArea: streetOrArea,
    description: description,
    history: [...history, entry],
    version: version + 1,
  );

  /// A copy with the reporter's new name; not a change of the report itself.
  Report withOwnerName(String name) => _copy(ownerName: name);

  DateTime get lastChangedAt => history.last.at;

  Report copyWith({
    ReportStatus? status,
    List<HistoryEntry>? history,
    bool? hidden,
  }) => _copy(
    status: status,
    history: history,
    hidden: hidden,
    version: version + 1,
  );

  /// The one place that lists every field. Fields that may become null are
  /// given as functions, so "not given" and "null" stay different.
  Report _copy({
    String? ownerName,
    List<ReportPhoto>? photos,
    ReportCategory? category,
    String? Function()? locationText,
    String? Function()? coordinates,
    bool? positionFromMap,
    String? streetOrArea,
    String? description,
    ReportStatus? status,
    List<HistoryEntry>? history,
    bool? hidden,
    int? version,
    String? Function()? duplicateOf,
    int? duplicateCount,
    List<LinkedReport>? linked,
  }) => Report(
    id: id,
    ownerId: ownerId,
    ownerName: ownerName ?? this.ownerName,
    photos: photos ?? this.photos,
    category: category ?? this.category,
    locationText: locationText == null ? this.locationText : locationText(),
    coordinates: coordinates == null ? this.coordinates : coordinates(),
    positionFromMap: positionFromMap ?? this.positionFromMap,
    streetOrArea: streetOrArea ?? this.streetOrArea,
    description: description ?? this.description,
    status: status ?? this.status,
    submittedAt: submittedAt,
    history: history ?? this.history,
    ai: ai,
    hidden: hidden ?? this.hidden,
    version: version ?? this.version,
    duplicateOf: duplicateOf == null ? this.duplicateOf : duplicateOf(),
    duplicateCount: duplicateCount ?? this.duplicateCount,
    linked: linked ?? this.linked,
  );
}

/// How a report id is shown to people: `R-4` is written `#FM-4`.
String reportLabel(String id) =>
    id.startsWith('R-') ? '#FM-${id.substring(2)}' : id;

/// A linked report as another resident may see it: no name, photo, notes or
/// exact location.
class LinkedReport {
  const LinkedReport({
    required this.id,
    required this.submittedAt,
    required this.streetOrArea,
    required this.isOriginal,
    this.status,
    this.category,
  });

  final String id;
  final DateTime submittedAt;
  final String streetOrArea;

  /// Status and category are public (City Reports shows them too).
  final ReportStatus? status;
  final ReportCategory? category;

  /// True when this is the original the owning report was joined to.
  final bool isOriginal;
}

/// An open report offered to a Resident as "maybe the same problem". It has
/// public fields only (no photos, name, notes or exact location).
class DuplicateCandidate {
  const DuplicateCandidate({
    required this.id,
    required this.category,
    required this.status,
    required this.submittedAt,
    required this.streetOrArea,
    required this.description,
    required this.reportCount,
  });

  final String id;
  final ReportCategory category;
  final ReportStatus status;
  final DateTime submittedAt;
  final String streetOrArea;
  final String description;

  /// How many residents reported this problem, including the original.
  final int reportCount;
}

/// One real-world problem as an Operator sees it: the original report and
/// every report that was linked to it as the same problem.
class IssueGroup {
  const IssueGroup({required this.original, required this.duplicates});

  final Report original;
  final List<Report> duplicates;

  int get reportCount => 1 + duplicates.length;

  /// Duplicates make an issue more urgent; more than this is "high".
  PriorityLevel get priority => priorityFor(duplicates.length);
}

enum PriorityLevel { normal, elevated, high }

const int elevatedDuplicates = 1;
const int highDuplicates = 3;

PriorityLevel priorityFor(int duplicateCount) {
  if (duplicateCount >= highDuplicates) return PriorityLevel.high;
  if (duplicateCount >= elevatedDuplicates) return PriorityLevel.elevated;
  return PriorityLevel.normal;
}

/// The public summary of a report shown in City Reports (FR-67). It has no
/// photos, coordinates, typed location, reporter name, notes or history.
class PublicReport {
  const PublicReport({
    required this.category,
    required this.status,
    required this.submittedAt,
    required this.streetOrArea,
    required this.description,
  });

  final ReportCategory category;
  final ReportStatus status;
  final DateTime submittedAt;
  final String streetOrArea;
  final String description;
}

/// A draft from the New Report form, validated before submission (FR-17).
class ReportDraft {
  const ReportDraft({
    required this.submissionId,
    required this.photos,
    required this.category,
    required this.locationText,
    required this.coordinates,
    required this.streetOrArea,
    required this.description,
    required this.ai,
    this.positionFromMap = false,
    this.duplicateOf,
  });

  /// Set when the Resident chose "This is the same problem" (warn, never block).
  final String? duplicateOf;

  /// Same id on every retry, so one submission creates one report (FR-19).
  final String submissionId;
  final List<ReportPhoto> photos;
  final ReportCategory? category;
  final String? locationText;
  final String? coordinates;

  /// The Resident chose [coordinates] on the map (FR-21), instead of the
  /// device finding them (FR-14).
  final bool positionFromMap;
  final String streetOrArea;
  final String description;
  final AiRecord ai;
}
