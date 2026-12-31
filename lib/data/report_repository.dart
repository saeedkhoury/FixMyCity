/// In-memory report store for the MVP demo. It plays the role of the backend:
/// every read and write is checked against the caller's role and ownership
/// here, not only in the screens (FR-60). Firebase replaces it later (ADR-0001).
library;

import '../domain/models.dart';
import '../domain/rules.dart';

/// Why a request was refused.
enum RepoError {
  notAllowed,
  invalidDraft,
  invalidTransition,
  finalStatus,
  staleReport,
  reasonRequired,
  textTooLong,
  notFound,
}

class RepoException implements Exception {
  const RepoException(this.error);
  final RepoError error;

  @override
  String toString() => 'RepoException($error)';
}

class ReportRepository {
  ReportRepository({List<Report> seed = const [], DateTime Function()? clock})
    : _reports = List.of(seed),
      _clock = clock ?? DateTime.now;

  final List<Report> _reports;
  final DateTime Function() _clock;

  /// "user id|submission id" to report id (FR-19, per user).
  final Map<String, String> _submissionToReport = {};
  int _nextId = 100;

  List<Report> _newestFirst(Iterable<Report> reports) =>
      reports.toList()..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

  /// FR-34, FR-38: only the caller's own reports.
  List<Report> myReports(AppUser user) {
    _require(user.role == UserRole.resident);
    return _newestFirst(_reports.where((r) => r.ownerId == user.id))
        .map(_decorate)
        .toList();
  }

  /// FR-43: every report, for Operators only.
  List<Report> allReports(AppUser user) {
    _require(user.role == UserRole.operator);
    return _newestFirst(_reports).map(_decorate).toList();
  }

  /// FR-35, FR-44: a Resident sees only their own report.
  Report reportFor(AppUser user, String id) {
    final report = _find(id);
    final isOwner = report.ownerId == user.id;
    _require(user.role == UserRole.operator || isOwner);
    return _decorate(report);
  }

  /// FR-67: public summary, open to everyone. Hidden and withdrawn are left out.
  List<PublicReport> cityReports() =>
      _publicFromServer ??
      _newestFirst(
        _reports.where((r) => !r.hidden && r.status != ReportStatus.withdrawn),
      ).map(_toPublic).toList();

  /// Every report, unchecked. Only the demo server uses it, to decide per
  /// caller what to send (see [visibleTo]).
  List<Report> get all => List.unmodifiable(_newestFirst(_reports));

  /// FR-60 at the data's home: what one caller may receive. Operators get
  /// every report, a Resident only their own, a Guest none.
  List<Report> visibleTo(AppUser? user) => switch (user?.role) {
    UserRole.operator => _newestFirst(_reports).map(_decorate).toList(),
    UserRole.resident => _newestFirst(
      _reports.where((r) => r.ownerId == user!.id),
    ).map(_decorate).toList(),
    null => const [],
  };

  /// Public summaries sent by the server for a client's cache.
  List<PublicReport>? _publicFromServer;

  /// Replaces the cache with what the server sent (sync).
  void replaceAll(List<Report> reports, {List<PublicReport>? public}) {
    _reports
      ..clear()
      ..addAll(reports);
    _publicFromServer = public;
  }

  /// Adds or replaces one report, after the server confirmed a change.
  void upsert(Report report) {
    final index = _reports.indexWhere((r) => r.id == report.id);
    if (index < 0) {
      _reports.add(report);
    } else {
      _reports[index] = report;
    }
  }

  /// FR-18, FR-19: stores a report once per submission id.
  Report submit(AppUser user, ReportDraft draft) {
    _require(user.role == UserRole.resident);
    final key = '${user.id}|${draft.submissionId}';
    final existingId = _submissionToReport[key];
    if (existingId != null) return _decorate(_find(existingId));
    if (validateDraft(draft).isNotEmpty) {
      throw const RepoException(RepoError.invalidDraft);
    }
    final rootId = _joinTarget(draft);
    final now = _clock();
    final report = Report(
      id: 'R-${_nextId++}',
      ownerId: user.id,
      ownerName: user.displayName,
      photos: List.unmodifiable(draft.photos),
      category: draft.category!,
      locationText: hasText(draft.locationText)
          ? draft.locationText!.trim()
          : null,
      coordinates: draft.coordinates,
      positionFromMap: draft.coordinates != null && draft.positionFromMap,
      streetOrArea: draft.streetOrArea.trim(),
      description: draft.description.trim(),
      status: ReportStatus.submitted,
      submittedAt: now,
      history: [
        HistoryEntry(
          kind: HistoryKind.created,
          actor: HistoryActor.resident,
          at: now,
          to: ReportStatus.submitted,
        ),
      ],
      ai: AiRecord(
        suggested: draft.ai.suggested,
        suggestedAt: draft.ai.suggestedAt,
        accepted: draft.ai.accepted && draft.ai.suggested == draft.category,
        submittedCategory: draft.category,
      ),
      duplicateOf: rootId,
    );
    _reports.add(report);
    _submissionToReport[key] = report.id;
    return _decorate(report);
  }

  /// FR-46 to FR-50: an Operator status change, refused when the report
  /// changed since [seenVersion] was read.
  Report changeStatus(
    AppUser user,
    String id, {
    required int seenVersion,
    required ReportStatus to,
    String? note,
    String? reason,
  }) {
    _require(user.role == UserRole.operator);
    final report = _find(id);
    if (report.version != seenVersion) {
      throw const RepoException(RepoError.staleReport);
    }
    if (isFinal(report.status)) {
      throw const RepoException(RepoError.finalStatus);
    }
    if (!canTransition(report.status, to)) {
      throw const RepoException(RepoError.invalidTransition);
    }
    final cleanNote = hasText(note) ? note!.trim() : null;
    final cleanReason = hasText(reason) ? reason!.trim() : null;
    if (to == ReportStatus.rejected && cleanReason == null) {
      throw const RepoException(RepoError.reasonRequired);
    }
    _checkLength(cleanNote);
    _checkLength(cleanReason);
    final entry = HistoryEntry(
      kind: HistoryKind.statusChange,
      actor: HistoryActor.operator,
      at: _clock(),
      from: report.status,
      to: to,
      note: cleanNote,
      reason: to == ReportStatus.rejected ? cleanReason : null,
    );
    return _replace(
      report.copyWith(status: to, history: [...report.history, entry]),
    );
  }

  /// FR-39: the owner corrects their own report while it is still Submitted.
  /// The new content and its history entry are stored together; an edit that
  /// changes nothing stores nothing, so sending it twice is harmless.
  Report edit(AppUser user, String id, ReportDraft draft) {
    _require(user.role == UserRole.resident);
    final before = _find(id);
    _require(before.ownerId == user.id);
    if (before.status != ReportStatus.submitted) {
      throw const RepoException(RepoError.invalidTransition);
    }
    if (validateDraft(draft).isNotEmpty) {
      throw const RepoException(RepoError.invalidDraft);
    }
    final changes = editedFields(before, draft);
    if (changes.isEmpty) return _decorate(before);
    final after = before.withContent(
      photos: draft.photos,
      category: draft.category!,
      locationText: cleanText(draft.locationText),
      coordinates: draft.coordinates,
      positionFromMap: draft.coordinates != null && draft.positionFromMap,
      streetOrArea: draft.streetOrArea.trim(),
      description: draft.description.trim(),
      entry: HistoryEntry(
        kind: HistoryKind.edited,
        actor: HistoryActor.resident,
        at: _clock(),
        changes: List.unmodifiable(changes),
      ),
    );
    _replace(after);
    _separateProblems(before, after);
    return _decorate(_find(id));
  }

  /// Reports are joined because they are about one problem. When an edit
  /// turns [before] into a report about another problem, the joined reports
  /// go on without it. A link that never matched was an Operator's own
  /// decision and stays.
  void _separateProblems(Report before, Report after) {
    bool parted(Report other) =>
        isSameProblem(before, other) && !isSameProblem(after, other);
    final originalId = after.duplicateOf;
    if (originalId == null) {
      final joined = _reports.where((r) => r.duplicateOf == after.id);
      if (joined.any(parted)) _handOverProblem(after.id);
      return;
    }
    if (!_reports.where((r) => r.id == originalId).any(parted)) return;
    _replace(
      after.withDuplicateOf(
        null,
        _linkEntry(
          HistoryKind.unlinked,
          originalId,
          actor: HistoryActor.service,
        ),
      ),
    );
  }

  /// FR-40: a Resident withdraws their own report while it is still
  /// Submitted. It stays in their list and leaves City Reports.
  Report withdraw(AppUser user, String id) {
    _require(user.role == UserRole.resident);
    final report = _find(id);
    _require(report.ownerId == user.id);
    if (report.status != ReportStatus.submitted) {
      throw const RepoException(RepoError.invalidTransition);
    }
    final entry = HistoryEntry(
      kind: HistoryKind.statusChange,
      actor: HistoryActor.resident,
      at: _clock(),
      from: report.status,
      to: ReportStatus.withdrawn,
    );
    final withdrawn = _replace(
      report.copyWith(
        status: ReportStatus.withdrawn,
        history: [...report.history, entry],
      ),
    );
    _handOverProblem(report.id);
    return withdrawn;
  }

  /// The first reporter withdrew [originalId] or made it another problem, but
  /// the problem is still there for the residents who joined it: the oldest
  /// report that is still open takes its place and the others join that one.
  void _handOverProblem(String originalId) {
    final open =
        _reports
            .where((r) => r.duplicateOf == originalId && !isFinal(r.status))
            .toList()
          ..sort((a, b) => a.submittedAt.compareTo(b.submittedAt));
    if (open.isEmpty) return;
    final lead = open.first;
    for (final r
        in _reports.where((r) => r.duplicateOf == originalId).toList()) {
      final isLead = r.id == lead.id;
      _replace(
        r.withDuplicateOf(
          isLead ? null : lead.id,
          _linkEntry(
            isLead ? HistoryKind.unlinked : HistoryKind.linked,
            isLead ? originalId : lead.id,
            actor: HistoryActor.service,
          ),
        ),
      );
    }
  }

  /// FR-70: hide from or show in City Reports, with a reason when hiding.
  Report setHidden(
    AppUser user,
    String id, {
    required bool hidden,
    String? reason,
  }) {
    _require(user.role == UserRole.operator);
    final report = _find(id);
    if (report.hidden == hidden) return report;
    final cleanReason = hasText(reason) ? reason!.trim() : null;
    if (hidden && cleanReason == null) {
      throw const RepoException(RepoError.reasonRequired);
    }
    _checkLength(cleanReason);
    final entry = HistoryEntry(
      kind: hidden ? HistoryKind.hidden : HistoryKind.shown,
      actor: HistoryActor.operator,
      at: _clock(),
      reason: cleanReason,
    );
    return _replace(
      report.copyWith(hidden: hidden, history: [...report.history, entry]),
    );
  }

  /// An Operator says [id] is the same problem as [originalId]. The report
  /// joins the root original, and any reports that were joined to it move
  /// along, so a group always has one root.
  Report linkDuplicate(AppUser user, String id, {required String originalId}) {
    _require(user.role == UserRole.operator);
    final report = _find(id);
    final rootId = _rootOf(originalId)!;
    if (rootId == report.id) {
      throw const RepoException(RepoError.invalidDraft);
    }
    if (_find(rootId).status == ReportStatus.withdrawn) {
      throw const RepoException(RepoError.finalStatus);
    }
    for (var i = 0; i < _reports.length; i++) {
      if (_reports[i].duplicateOf == report.id) {
        _reports[i] = _reports[i].withDuplicateOf(
          rootId,
          _linkEntry(HistoryKind.linked, rootId),
        );
      }
    }
    return _replace(
      report.withDuplicateOf(rootId, _linkEntry(HistoryKind.linked, rootId)),
    );
  }

  /// An Operator says [id] is its own problem after all.
  Report unlinkDuplicate(AppUser user, String id) {
    _require(user.role == UserRole.operator);
    final report = _find(id);
    final before = report.duplicateOf;
    if (before == null) return report;
    return _replace(
      report.withDuplicateOf(null, _linkEntry(HistoryKind.unlinked, before)),
    );
  }

  HistoryEntry _linkEntry(
    HistoryKind kind,
    String originalId, {
    HistoryActor actor = HistoryActor.operator,
  }) => HistoryEntry(kind: kind, actor: actor, at: _clock(), note: originalId);

  /// FR-06: keeps the reporter name shown to Operators in step with Settings.
  void renameOwner(AppUser user) {
    for (var i = 0; i < _reports.length; i++) {
      final r = _reports[i];
      if (r.ownerId != user.id) continue;
      _reports[i] = r.withOwnerName(user.displayName);
    }
  }

  /// Adds the duplicate count and the linked reports. Computed from the
  /// reports this repository holds; a Resident's cache holds only their own,
  /// so what the server already sent is kept when it is larger.
  Report _decorate(Report r) {
    final List<LinkedReport> derived;
    if (r.duplicateOf != null) {
      final original = _reports.where((o) => o.id == r.duplicateOf);
      derived = [
        for (final o in original)
          LinkedReport(
            id: o.id,
            submittedAt: o.submittedAt,
            streetOrArea: o.streetOrArea,
            isOriginal: true,
            status: o.status,
            category: o.category,
          ),
      ];
    } else {
      derived = [
        for (final d in _newestFirst(
          _reports.where((d) => d.duplicateOf == r.id),
        ))
          LinkedReport(
            id: d.id,
            submittedAt: d.submittedAt,
            streetOrArea: d.streetOrArea,
            isOriginal: false,
            status: d.status,
            category: d.category,
          ),
      ];
    }
    final count = r.duplicateOf == null ? derived.length : 0;
    return r.withLinks(
      count: count > r.duplicateCount ? count : r.duplicateCount,
      linked: derived.length >= r.linked.length ? derived : r.linked,
    );
  }

  /// How many reports were linked to [id] as the same problem.
  int duplicateCount(String id) =>
      _reports.where((r) => r.duplicateOf == id).length;

  /// Open reports of the same category on the same street that [user] did
  /// not write: shown as "maybe the same problem". A warning only; it never
  /// blocks a submission.
  List<DuplicateCandidate> possibleDuplicates(
    AppUser user, {
    required ReportCategory category,
    required String streetOrArea,
  }) {
    _require(user.role == UserRole.resident);
    return _reports
        .where(
          (r) =>
              r.duplicateOf == null &&
              r.ownerId != user.id &&
              r.category == category &&
              !r.hidden &&
              !isFinal(r.status) &&
              isSameStreet(r.streetOrArea, streetOrArea),
        )
        .map(
          (r) => DuplicateCandidate(
            id: r.id,
            category: r.category,
            status: r.status,
            submittedAt: r.submittedAt,
            streetOrArea: r.streetOrArea,
            description: r.description,
            reportCount: 1 + duplicateCount(r.id),
          ),
        )
        .toList();
  }

  /// Operator priority: one group per problem, the one reported by the most
  /// residents first; equal counts: the older problem first. Finished
  /// problems ([isProblemFinished]) go after the open ones.
  List<IssueGroup> issuesByPriority(AppUser user) {
    _require(user.role == UserRole.operator);
    final groups = _reports
        .where((r) => r.duplicateOf == null)
        .map(
          (r) => IssueGroup(
            original: r,
            duplicates: _newestFirst(
              _reports.where((d) => d.duplicateOf == r.id),
            ),
          ),
        )
        .toList();
    int open(IssueGroup g) => isProblemFinished(g) ? 1 : 0;
    groups.sort((a, b) {
      final byOpen = open(a).compareTo(open(b));
      if (byOpen != 0) return byOpen;
      final byCount = b.reportCount.compareTo(a.reportCount);
      if (byCount != 0) return byCount;
      return a.original.submittedAt.compareTo(b.original.submittedAt);
    });
    return List.unmodifiable(groups);
  }

  /// The problem a new report joins. When it ended after the Resident chose
  /// it, or belongs to another category, the report is kept as a problem of
  /// its own instead of being refused.
  String? _joinTarget(ReportDraft draft) {
    final rootId = _rootOf(draft.duplicateOf);
    if (rootId == null) return null;
    final root = _find(rootId);
    return isFinal(root.status) || root.category != draft.category
        ? null
        : rootId;
  }

  /// The original report a new duplicate joins; a duplicate of a duplicate
  /// joins the original. Throws when the target does not exist.
  String? _rootOf(String? id) {
    if (id == null) return null;
    final target = _find(id);
    return target.duplicateOf ?? target.id;
  }

  Report _find(String id) => _reports.firstWhere(
    (r) => r.id == id,
    orElse: () => throw const RepoException(RepoError.notFound),
  );

  Report _replace(Report updated) {
    final index = _reports.indexWhere((r) => r.id == updated.id);
    _reports[index] = updated;
    return updated;
  }

  void _require(bool allowed) {
    if (!allowed) throw const RepoException(RepoError.notAllowed);
  }

  void _checkLength(String? text) {
    if (text != null && text.length > maxTextLength) {
      throw const RepoException(RepoError.textTooLong);
    }
  }

  PublicReport _toPublic(Report r) => PublicReport(
    category: r.category,
    status: r.status,
    submittedAt: r.submittedAt,
    streetOrArea: r.streetOrArea,
    description: r.description,
  );
}
