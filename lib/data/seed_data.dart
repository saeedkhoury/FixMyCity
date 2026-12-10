/// Synthetic demo data (workshop step 05: "using synthetic data"). Names,
/// streets and accounts are invented; no real person or report is included.
library;

import '../domain/models.dart';

/// Demo sign-in accounts. These are test values for the local demo only.
const String demoResidentEmail = 'dana@example.com';
const String demoResidentPassword = 'resident123';
const String demoOperatorEmail = 'operator@example.com';
const String demoOperatorPassword = 'operator123';

const AppUser demoResident = AppUser(
  id: 'U-1',
  email: demoResidentEmail,
  displayName: 'Dana Levi',
  role: UserRole.resident,
);

const AppUser otherResident = AppUser(
  id: 'U-2',
  email: 'omar@example.com',
  displayName: 'Omar Haddad',
  role: UserRole.resident,
);

const AppUser demoOperator = AppUser(
  id: 'U-op',
  email: demoOperatorEmail,
  displayName: 'Municipal Operator',
  role: UserRole.operator,
  areaId: 'tiberias',
);

List<(AppUser, String)> seedAccounts() => const [
  (demoResident, demoResidentPassword),
  (otherResident, 'resident456'),
  (demoOperator, demoOperatorPassword),
];

/// The sample photo gallery that stands in for the camera and photo library.
/// The last photo is deliberately unclear, so the AI returns no suggestion.
const List<ReportPhoto> samplePhotos = [
  ReportPhoto(
    id: 'P-pothole',
    scene: ReportCategory.roadAndPotholes,
    aiCategory: ReportCategory.roadAndPotholes,
  ),
  ReportPhoto(
    id: 'P-light',
    scene: ReportCategory.streetlights,
    aiCategory: ReportCategory.streetlights,
  ),
  ReportPhoto(
    id: 'P-sidewalk',
    scene: ReportCategory.sidewalks,
    aiCategory: ReportCategory.sidewalks,
  ),
  ReportPhoto(
    id: 'P-waste',
    scene: ReportCategory.wasteAndDumping,
    aiCategory: ReportCategory.wasteAndDumping,
  ),
  ReportPhoto(
    id: 'P-bench',
    scene: ReportCategory.damagedProperty,
    aiCategory: ReportCategory.damagedProperty,
  ),
  ReportPhoto(id: 'P-unclear', scene: ReportCategory.other, aiCategory: null),
];

ReportPhoto _photo(String id) => samplePhotos.firstWhere((p) => p.id == id);

HistoryEntry _created(DateTime at) => HistoryEntry(
  kind: HistoryKind.created,
  actor: HistoryActor.resident,
  at: at,
  to: ReportStatus.submitted,
);

HistoryEntry _change(
  DateTime at,
  ReportStatus from,
  ReportStatus to, {
  String? note,
  String? reason,
}) => HistoryEntry(
  kind: HistoryKind.statusChange,
  actor: HistoryActor.operator,
  at: at,
  from: from,
  to: to,
  note: note,
  reason: reason,
);

/// Residents who only appear as reporters of duplicates in the demo data.
const List<(String, String)> _neighbours = [
  ('U-3', 'Noor Khalil'),
  ('U-4', 'Yossi Cohen'),
  ('U-5', 'Rana Mansour'),
];

/// A report from a neighbour, linked to [original] as the same problem.
Report _duplicate({
  required String id,
  required int neighbour,
  required Report original,
  required DateTime at,
  required String description,
}) {
  final (ownerId, ownerName) = _neighbours[neighbour];
  return Report(
    id: id,
    ownerId: ownerId,
    ownerName: ownerName,
    photos: original.photos,
    category: original.category,
    locationText: null,
    coordinates: original.coordinates,
    streetOrArea: original.streetOrArea,
    description: description,
    status: ReportStatus.submitted,
    submittedAt: at,
    history: [_created(at)],
    ai: AiRecord(submittedCategory: original.category),
    duplicateOf: original.id,
  );
}

/// Seed reports, dated relative to [now] so the demo always looks recent.
List<Report> seedReports(DateTime now) {
  DateTime daysAgo(int days, int hour, int minute) =>
      DateTime(now.year, now.month, now.day - days, hour, minute);

  final pothole = daysAgo(6, 10, 5);
  final light = daysAgo(10, 18, 30);
  final waste = daysAgo(17, 8, 15);
  final sidewalk = daysAgo(3, 12, 40);
  final bench = daysAgo(1, 9, 20);

  final base = <Report>[
    Report(
      id: 'R-1',
      ownerId: demoResident.id,
      ownerName: demoResident.displayName,
      photos: [_photo('P-pothole'), _photo('P-unclear')],
      category: ReportCategory.roadAndPotholes,
      locationText: null,
      coordinates: '32.7940, 35.5310',
      streetOrArea: 'HaGalil Street',
      description: 'Deep pothole next to the bus stop.',
      status: ReportStatus.inProgress,
      submittedAt: pothole,
      history: [
        _created(pothole),
        _change(
          pothole.add(const Duration(hours: 6, minutes: 35)),
          ReportStatus.submitted,
          ReportStatus.inReview,
        ),
        _change(
          pothole.add(const Duration(days: 1, hours: -1)),
          ReportStatus.inReview,
          ReportStatus.inProgress,
          note: 'Repair crew assigned.',
        ),
      ],
      ai: AiRecord(
        suggested: ReportCategory.roadAndPotholes,
        suggestedAt: pothole,
        accepted: true,
        submittedCategory: ReportCategory.roadAndPotholes,
      ),
      version: 3,
    ),
    Report(
      id: 'R-2',
      ownerId: demoResident.id,
      ownerName: demoResident.displayName,
      photos: [_photo('P-light')],
      category: ReportCategory.streetlights,
      locationText: 'Near the park entrance on Herzl Street',
      coordinates: '32.7915, 35.5322',
      streetOrArea: 'Herzl Street',
      description: 'Streetlight off for three nights.',
      status: ReportStatus.submitted,
      submittedAt: light,
      history: [_created(light)],
      ai: const AiRecord(submittedCategory: ReportCategory.streetlights),
    ),
    Report(
      id: 'R-3',
      ownerId: demoResident.id,
      ownerName: demoResident.displayName,
      photos: [_photo('P-waste')],
      category: ReportCategory.wasteAndDumping,
      locationText: 'Behind the community centre',
      coordinates: '32.7985, 35.5236',
      streetOrArea: 'Neve Oz',
      description: 'Old furniture dumped next to the bins.',
      status: ReportStatus.resolved,
      submittedAt: waste,
      history: [
        _created(waste),
        _change(
          waste.add(const Duration(hours: 3)),
          ReportStatus.submitted,
          ReportStatus.inReview,
        ),
        _change(
          waste.add(const Duration(days: 2)),
          ReportStatus.inReview,
          ReportStatus.resolved,
          note: 'Collected by the sanitation team.',
        ),
      ],
      ai: AiRecord(
        suggested: ReportCategory.wasteAndDumping,
        suggestedAt: waste,
        accepted: true,
        submittedCategory: ReportCategory.wasteAndDumping,
      ),
      version: 3,
    ),
    Report(
      id: 'R-4',
      ownerId: otherResident.id,
      ownerName: otherResident.displayName,
      photos: [_photo('P-sidewalk')],
      category: ReportCategory.sidewalks,
      locationText: null,
      coordinates: '32.7921, 35.5288',
      streetOrArea: 'Ha-Yarden Street',
      description: 'Broken paving stones, hard to pass with a stroller.',
      status: ReportStatus.inReview,
      submittedAt: sidewalk,
      history: [
        _created(sidewalk),
        _change(
          sidewalk.add(const Duration(hours: 2)),
          ReportStatus.submitted,
          ReportStatus.inReview,
        ),
      ],
      ai: const AiRecord(submittedCategory: ReportCategory.sidewalks),
      version: 2,
    ),
    Report(
      id: 'R-5',
      ownerId: otherResident.id,
      ownerName: otherResident.displayName,
      photos: [_photo('P-bench')],
      category: ReportCategory.damagedProperty,
      locationText: 'Promenade, opposite the kiosk',
      coordinates: '32.7898, 35.5390',
      streetOrArea: 'Lakeside Promenade',
      description: 'A bench with a broken seat.',
      status: ReportStatus.submitted,
      submittedAt: bench,
      history: [_created(bench)],
      ai: AiRecord(
        suggested: ReportCategory.damagedProperty,
        suggestedAt: bench,
        accepted: true,
        submittedCategory: ReportCategory.damagedProperty,
      ),
    ),
  ];

  Report byId(String id) => base.firstWhere((r) => r.id == id);
  return [
    ...base,
    _duplicate(
      id: 'R-6',
      neighbour: 0,
      original: byId('R-4'),
      at: daysAgo(2, 17, 5),
      description: 'Paving stones are loose by the school gate.',
    ),
    _duplicate(
      id: 'R-7',
      neighbour: 1,
      original: byId('R-4'),
      at: daysAgo(2, 8, 45),
      description: 'Someone tripped here this morning.',
    ),
    _duplicate(
      id: 'R-8',
      neighbour: 2,
      original: byId('R-4'),
      at: daysAgo(1, 19, 10),
      description: 'Dangerous for wheelchairs, please fix.',
    ),
    _duplicate(
      id: 'R-9',
      neighbour: 0,
      original: byId('R-2'),
      at: daysAgo(4, 21, 0),
      description: 'The light by the park has been dark all week.',
    ),
  ];
}
