/// Where reports live. [LocalGateway] keeps them in memory (tests, offline
/// demo). [RemoteGateway] syncs with the demo server so the mobile app and
/// the municipal CRM show the same data. Reads stay synchronous from a local
/// cache; every write goes through the gateway and is confirmed by it.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../domain/models.dart';
import 'report_json.dart';
import 'report_repository.dart';

/// The server could not be reached or did not answer in time (FR-20).
class GatewayOfflineException implements Exception {
  const GatewayOfflineException();
}

abstract class ReportGateway extends ChangeNotifier {
  /// Synchronous read model used by the screens.
  ReportRepository get cache;

  /// True when reports are shared with the municipal CRM through the demo
  /// server; false when everything stays in memory on this device.
  bool get isShared => false;

  /// True while the last sync with the server succeeded.
  bool get isLive;

  /// True once the data for the current viewer has arrived at least once.
  bool get hasViewerData;
  DateTime? get lastSync;
  bool get supportsUploads;

  /// Who is looking; the server sends only what this user may see (FR-60).
  void setViewer(AppUser? user);
  Future<void> refresh();

  Future<Report> submit(AppUser user, ReportDraft draft);

  /// Open reports from other residents that may be the same problem. Asked
  /// of the gateway, not read from [cache]: a resident's cache holds only
  /// their own reports.
  Future<List<DuplicateCandidate>> possibleDuplicates(
    AppUser user, {
    required ReportCategory category,
    required String streetOrArea,
  });
  Future<Report> changeStatus(
    AppUser user,
    String id, {
    required int seenVersion,
    required ReportStatus to,
    String? note,
    String? reason,
  });

  /// FR-39: saves the owner's corrections to a Submitted report.
  Future<Report> edit(AppUser user, String id, ReportDraft draft);
  Future<Report> withdraw(AppUser user, String id);
  Future<Report> setHidden(
    AppUser user,
    String id, {
    required bool hidden,
    String? reason,
  });
  Future<Report> linkDuplicate(
    AppUser user,
    String id, {
    required String originalId,
  });
  Future<Report> unlinkDuplicate(AppUser user, String id);
  Future<void> renameOwner(AppUser user);
  Future<ReportPhoto> uploadPhoto(Uint8List bytes, String contentType);

  /// Full address of an uploaded photo's [path].
  String photoUrl(String path);

  /// Puts the synthetic demo data back (presenter control).
  Future<void> resetDemo();
}

class LocalGateway extends ReportGateway {
  LocalGateway(this.cache);

  @override
  final ReportRepository cache;

  @override
  bool get isLive => true;
  @override
  bool get hasViewerData => true;
  @override
  DateTime? get lastSync => null;
  @override
  bool get supportsUploads => false;

  @override
  void setViewer(AppUser? user) {}

  @override
  Future<void> refresh() async => notifyListeners();

  @override
  Future<Report> submit(AppUser user, ReportDraft draft) async =>
      _changed(cache.submit(user, draft));

  @override
  Future<List<DuplicateCandidate>> possibleDuplicates(
    AppUser user, {
    required ReportCategory category,
    required String streetOrArea,
  }) async => cache.possibleDuplicates(
    user,
    category: category,
    streetOrArea: streetOrArea,
  );

  @override
  Future<Report> changeStatus(
    AppUser user,
    String id, {
    required int seenVersion,
    required ReportStatus to,
    String? note,
    String? reason,
  }) async => _changed(
    cache.changeStatus(
      user,
      id,
      seenVersion: seenVersion,
      to: to,
      note: note,
      reason: reason,
    ),
  );

  @override
  Future<Report> edit(AppUser user, String id, ReportDraft draft) async =>
      _changed(cache.edit(user, id, draft));

  @override
  Future<Report> withdraw(AppUser user, String id) async =>
      _changed(cache.withdraw(user, id));

  @override
  Future<Report> setHidden(
    AppUser user,
    String id, {
    required bool hidden,
    String? reason,
  }) async =>
      _changed(cache.setHidden(user, id, hidden: hidden, reason: reason));

  @override
  Future<Report> linkDuplicate(
    AppUser user,
    String id, {
    required String originalId,
  }) async => _changed(cache.linkDuplicate(user, id, originalId: originalId));

  @override
  Future<Report> unlinkDuplicate(AppUser user, String id) async =>
      _changed(cache.unlinkDuplicate(user, id));

  @override
  Future<void> renameOwner(AppUser user) async {
    cache.renameOwner(user);
    notifyListeners();
  }

  @override
  Future<ReportPhoto> uploadPhoto(Uint8List bytes, String contentType) =>
      throw UnsupportedError('Uploads need the demo server.');

  @override
  String photoUrl(String path) => path;

  @override
  Future<void> resetDemo() async => notifyListeners();

  Report _changed(Report report) {
    notifyListeners();
    return report;
  }
}

class RemoteGateway extends ReportGateway {
  RemoteGateway(
    this.baseUrl, {
    http.Client? client,
    this.pollInterval = const Duration(milliseconds: 1500),
    this.timeout = const Duration(seconds: 10),
  }) : _client = client ?? http.Client();

  /// For example `http://localhost:8080`.
  final Uri baseUrl;
  final http.Client _client;
  final Duration pollInterval;
  final Duration timeout;

  @override
  final ReportRepository cache = ReportRepository();

  AppUser? _viewer;
  Timer? _timer;
  bool _isLive = false;
  DateTime? _lastSync;
  int _rev = -1;
  bool _disposed = false;

  /// Changes with the viewer; answers for an earlier viewer are dropped, so
  /// one user never sees another user's data after switching accounts.
  int _generation = 0;
  int _syncedGeneration = -1;

  /// Counts our own writes; a poll that started before one is discarded.
  int _writes = 0;

  @override
  bool get hasViewerData => _syncedGeneration == _generation;
  Future<void>? _inFlight;

  @override
  bool get isShared => true;
  @override
  bool get isLive => _isLive;
  @override
  DateTime? get lastSync => _lastSync;
  @override
  bool get supportsUploads => true;

  /// Starts the periodic sync.
  void start() {
    _timer ??= Timer.periodic(pollInterval, (_) => refresh());
    unawaited(refresh());
  }

  @override
  void setViewer(AppUser? user) {
    _viewer = user;
    _generation++;
    _rev = -1; // force a full reload for the new viewer
    cache.replaceAll(const []); // nothing of the previous viewer stays
    unawaited(refresh());
  }

  Map<String, String> get _viewerQuery => {
    if (_viewer != null) 'uid': _viewer!.id,
    if (_viewer != null) 'role': _viewer!.role.name,
    'rev': '$_rev',
  };

  @override
  Future<void> refresh() {
    // One request at a time; callers wait for the one already running.
    return _inFlight ??= _refresh().whenComplete(() => _inFlight = null);
  }

  Future<void> _refresh() async {
    final generation = _generation;
    final writes = _writes;
    try {
      final uri = baseUrl
          .resolve('/api/state')
          .replace(queryParameters: _viewerQuery);
      final response = await _client.get(uri).timeout(timeout);
      if (_disposed || generation != _generation) return;
      final body = jsonDecode(response.body) as Map<String, Object?>;
      _isLive = response.statusCode == 200;
      _lastSync = DateTime.now();
      final staleByWrite = writes != _writes;
      if (_isLive && !staleByWrite && body['unchanged'] != true) _apply(body);
      if (_isLive && !staleByWrite) _syncedGeneration = generation;
      notifyListeners();
    } on Object catch (e) {
      // Network errors and unexpected answers (e.g. an older app build).
      if (_disposed) return;
      debugPrint('Sync failed: $e');
      _isLive = false;
      notifyListeners();
    }
    // A viewer change or a write of ours during the request: the answer is
    // out of date, so ask again (callers of refresh() wait for this too).
    if (!_disposed && (generation != _generation || writes != _writes)) {
      await _refresh();
    }
  }

  void _apply(Map<String, Object?> body) {
    _rev = (body['rev']! as num).toInt();
    final reports = (body['reports']! as List)
        .cast<Map<String, Object?>>()
        .map(reportFromJson)
        .toList();
    final public = (body['public']! as List)
        .cast<Map<String, Object?>>()
        .map(publicFromJson)
        .toList();
    cache.replaceAll(reports, public: public);
  }

  Future<Report> _postReport(String path, Map<String, Object?> body) async {
    final generation = _generation;
    final json = await _post(path, body);
    final report = reportFromJson(json['report']! as Map<String, Object?>);
    if (_disposed || generation != _generation) return report;
    cache.upsert(report);
    _writes++;
    // The answer may be older than a snapshot a poll already applied, so do
    // not trust it for good: force an authoritative reload.
    _rev = -1;
    notifyListeners();
    unawaited(refresh());
    return report;
  }

  Future<Map<String, Object?>> _post(
    String path,
    Object body, {
    String contentType = 'application/json',
  }) async {
    final http.Response response;
    try {
      response = await _client
          .post(
            baseUrl.resolve(path),
            headers: {'content-type': contentType},
            body: body is Uint8List ? body : jsonEncode(body),
          )
          .timeout(timeout);
    } on Exception {
      throw const GatewayOfflineException();
    }
    final json = jsonDecode(response.body) as Map<String, Object?>;
    if (response.statusCode != 200) {
      final error = RepoError.values.firstWhere(
        (e) => e.name == json['error'],
        orElse: () => RepoError.notAllowed,
      );
      throw RepoException(error);
    }
    return json;
  }

  @override
  Future<List<DuplicateCandidate>> possibleDuplicates(
    AppUser user, {
    required ReportCategory category,
    required String streetOrArea,
  }) async {
    final json = await _post('/api/duplicates', {
      'user': userToJson(user),
      'category': category.name,
      'street': streetOrArea,
    });
    return (json['candidates']! as List)
        .cast<Map<String, Object?>>()
        .map(candidateFromJson)
        .toList();
  }

  @override
  Future<Report> submit(AppUser user, ReportDraft draft) => _postReport(
    '/api/reports',
    {'user': userToJson(user), 'draft': draftToJson(draft)},
  );

  @override
  Future<Report> changeStatus(
    AppUser user,
    String id, {
    required int seenVersion,
    required ReportStatus to,
    String? note,
    String? reason,
  }) => _postReport('/api/reports/$id/status', {
    'user': userToJson(user),
    'seenVersion': seenVersion,
    'to': to.name,
    'note': note,
    'reason': reason,
  });

  @override
  Future<Report> edit(AppUser user, String id, ReportDraft draft) =>
      _postReport('/api/reports/$id/edit', {
        'user': userToJson(user),
        'draft': draftToJson(draft),
      });

  @override
  Future<Report> withdraw(AppUser user, String id) =>
      _postReport('/api/reports/$id/withdraw', {'user': userToJson(user)});

  @override
  Future<Report> setHidden(
    AppUser user,
    String id, {
    required bool hidden,
    String? reason,
  }) => _postReport('/api/reports/$id/hidden', {
    'user': userToJson(user),
    'hidden': hidden,
    'reason': reason,
  });

  @override
  Future<Report> linkDuplicate(
    AppUser user,
    String id, {
    required String originalId,
  }) => _postReport('/api/reports/$id/link', {
    'user': userToJson(user),
    'originalId': originalId,
  });

  @override
  Future<Report> unlinkDuplicate(AppUser user, String id) =>
      _postReport('/api/reports/$id/unlink', {'user': userToJson(user)});

  @override
  Future<void> renameOwner(AppUser user) async {
    await _post('/api/users/rename', {'user': userToJson(user)});
    unawaited(refresh());
  }

  @override
  Future<ReportPhoto> uploadPhoto(Uint8List bytes, String contentType) async {
    final json = await _post('/api/photos', bytes, contentType: contentType);
    return ReportPhoto.uploaded(
      id: json['id']! as String,
      url: json['url']! as String,
    );
  }

  @override
  String photoUrl(String path) => baseUrl.resolve(path).toString();

  @override
  Future<void> resetDemo() async {
    final viewer = _viewer;
    if (viewer == null) return;
    await _post('/api/reset', {'user': userToJson(viewer)});
    _rev = -1;
    await refresh();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _client.close();
    super.dispose();
  }
}
