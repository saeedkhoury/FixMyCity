/// JSON for the demo server's API. Pure Dart (no Flutter imports), so the
/// server in `tool/demo_server.dart` and the apps share one format.
library;

import '../domain/models.dart';

T _enum<T extends Enum>(List<T> values, Object? name) =>
    values.firstWhere((v) => v.name == name);

T? _enumOrNull<T extends Enum>(List<T> values, Object? name) =>
    name == null ? null : _enum(values, name);

String? _date(DateTime? d) => d?.toUtc().toIso8601String();
DateTime? _parseDate(Object? s) =>
    s == null ? null : DateTime.parse(s as String).toLocal();

Map<String, Object?> photoToJson(ReportPhoto p) => {
  'id': p.id,
  'scene': p.scene.name,
  'aiCategory': p.aiCategory?.name,
  'url': p.url,
};

ReportPhoto photoFromJson(Map<String, Object?> j) => ReportPhoto(
  id: j['id']! as String,
  scene: _enum(ReportCategory.values, j['scene']),
  aiCategory: _enumOrNull(ReportCategory.values, j['aiCategory']),
  url: j['url'] as String?,
);

Map<String, Object?> userToJson(AppUser u) => {
  'id': u.id,
  'email': u.email,
  'displayName': u.displayName,
  'role': u.role.name,
  'areaId': u.areaId,
};

AppUser userFromJson(Map<String, Object?> j) => AppUser(
  id: j['id']! as String,
  email: (j['email'] as String?) ?? '',
  displayName: j['displayName']! as String,
  role: _enum(UserRole.values, j['role']),
  areaId: j['areaId'] as String?,
);

Map<String, Object?> aiToJson(AiRecord a) => {
  'suggested': a.suggested?.name,
  'suggestedAt': _date(a.suggestedAt),
  'accepted': a.accepted,
  'submittedCategory': a.submittedCategory?.name,
};

AiRecord aiFromJson(Map<String, Object?> j) => AiRecord(
  suggested: _enumOrNull(ReportCategory.values, j['suggested']),
  suggestedAt: _parseDate(j['suggestedAt']),
  accepted: j['accepted'] == true,
  submittedCategory: _enumOrNull(ReportCategory.values, j['submittedCategory']),
);

Map<String, Object?> historyToJson(HistoryEntry h) => {
  'kind': h.kind.name,
  'actor': h.actor.name,
  'at': _date(h.at),
  'from': h.from?.name,
  'to': h.to?.name,
  'note': h.note,
  'reason': h.reason,
  if (h.changes.isNotEmpty)
    'changes': [
      for (final c in h.changes)
        {'field': c.field.name, 'from': c.from, 'to': c.to},
    ],
};

HistoryEntry historyFromJson(Map<String, Object?> j) => HistoryEntry(
  kind: _enum(HistoryKind.values, j['kind']),
  actor: _enum(HistoryActor.values, j['actor']),
  at: _parseDate(j['at'])!,
  from: _enumOrNull(ReportStatus.values, j['from']),
  to: _enumOrNull(ReportStatus.values, j['to']),
  note: j['note'] as String?,
  reason: j['reason'] as String?,
  changes: j['changes'] == null
      ? const []
      : [
          for (final c in _list(j['changes']))
            FieldChange(
              _enum(EditField.values, c['field']),
              from: c['from'] as String?,
              to: c['to'] as String?,
            ),
        ],
);

List<Map<String, Object?>> _list(Object? value) =>
    (value! as List).cast<Map<String, Object?>>();

Map<String, Object?> reportToJson(Report r) => {
  'id': r.id,
  'ownerId': r.ownerId,
  'ownerName': r.ownerName,
  'photos': r.photos.map(photoToJson).toList(),
  'category': r.category.name,
  'locationText': r.locationText,
  'coordinates': r.coordinates,
  'positionFromMap': r.positionFromMap,
  'streetOrArea': r.streetOrArea,
  'description': r.description,
  'status': r.status.name,
  'submittedAt': _date(r.submittedAt),
  'history': r.history.map(historyToJson).toList(),
  'ai': aiToJson(r.ai),
  'hidden': r.hidden,
  'version': r.version,
  'duplicateOf': r.duplicateOf,
  'duplicateCount': r.duplicateCount,
  'linked': r.linked.map(linkedToJson).toList(),
};

Report reportFromJson(Map<String, Object?> j) => Report(
  id: j['id']! as String,
  ownerId: j['ownerId']! as String,
  ownerName: j['ownerName']! as String,
  photos: _list(j['photos']).map(photoFromJson).toList(),
  category: _enum(ReportCategory.values, j['category']),
  locationText: j['locationText'] as String?,
  coordinates: j['coordinates'] as String?,
  positionFromMap: j['positionFromMap'] == true,
  streetOrArea: j['streetOrArea']! as String,
  description: (j['description'] as String?) ?? '',
  status: _enum(ReportStatus.values, j['status']),
  submittedAt: _parseDate(j['submittedAt'])!,
  history: _list(j['history']).map(historyFromJson).toList(),
  ai: aiFromJson(j['ai']! as Map<String, Object?>),
  hidden: j['hidden'] == true,
  version: (j['version'] as num?)?.toInt() ?? 1,
  duplicateOf: j['duplicateOf'] as String?,
  duplicateCount: (j['duplicateCount'] as num?)?.toInt() ?? 0,
  linked: j['linked'] == null
      ? const []
      : _list(j['linked']).map(linkedFromJson).toList(),
);

Map<String, Object?> linkedToJson(LinkedReport l) => {
  'id': l.id,
  'submittedAt': _date(l.submittedAt),
  'streetOrArea': l.streetOrArea,
  'isOriginal': l.isOriginal,
  'status': l.status?.name,
  'category': l.category?.name,
};

LinkedReport linkedFromJson(Map<String, Object?> j) => LinkedReport(
  id: j['id']! as String,
  submittedAt: _parseDate(j['submittedAt'])!,
  streetOrArea: (j['streetOrArea'] as String?) ?? '',
  isOriginal: j['isOriginal'] == true,
  status: _enumOrNull(ReportStatus.values, j['status']),
  category: _enumOrNull(ReportCategory.values, j['category']),
);

Map<String, Object?> draftToJson(ReportDraft d) => {
  'submissionId': d.submissionId,
  'photos': d.photos.map(photoToJson).toList(),
  'category': d.category?.name,
  'locationText': d.locationText,
  'coordinates': d.coordinates,
  'positionFromMap': d.positionFromMap,
  'streetOrArea': d.streetOrArea,
  'description': d.description,
  'ai': aiToJson(d.ai),
  'duplicateOf': d.duplicateOf,
};

ReportDraft draftFromJson(Map<String, Object?> j) => ReportDraft(
  submissionId: j['submissionId']! as String,
  photos: _list(j['photos']).map(photoFromJson).toList(),
  category: _enumOrNull(ReportCategory.values, j['category']),
  locationText: j['locationText'] as String?,
  coordinates: j['coordinates'] as String?,
  positionFromMap: j['positionFromMap'] == true,
  streetOrArea: (j['streetOrArea'] as String?) ?? '',
  description: (j['description'] as String?) ?? '',
  ai: aiFromJson(j['ai']! as Map<String, Object?>),
  duplicateOf: j['duplicateOf'] as String?,
);

Map<String, Object?> publicToJson(PublicReport p) => {
  'category': p.category.name,
  'status': p.status.name,
  'submittedAt': _date(p.submittedAt),
  'streetOrArea': p.streetOrArea,
  'description': p.description,
};

PublicReport publicFromJson(Map<String, Object?> j) => PublicReport(
  category: _enum(ReportCategory.values, j['category']),
  status: _enum(ReportStatus.values, j['status']),
  submittedAt: _parseDate(j['submittedAt'])!,
  streetOrArea: j['streetOrArea']! as String,
  description: (j['description'] as String?) ?? '',
);

Map<String, Object?> candidateToJson(DuplicateCandidate c) => {
  'id': c.id,
  'category': c.category.name,
  'status': c.status.name,
  'submittedAt': _date(c.submittedAt),
  'streetOrArea': c.streetOrArea,
  'description': c.description,
  'reportCount': c.reportCount,
};

DuplicateCandidate candidateFromJson(Map<String, Object?> j) =>
    DuplicateCandidate(
      id: j['id']! as String,
      category: _enum(ReportCategory.values, j['category']),
      status: _enum(ReportStatus.values, j['status']),
      submittedAt: _parseDate(j['submittedAt'])!,
      streetOrArea: j['streetOrArea']! as String,
      description: (j['description'] as String?) ?? '',
      reportCount: (j['reportCount']! as num).toInt(),
    );
