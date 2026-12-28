/// The local demo server: one shared, in-memory copy of all reports for the
/// mobile app and the municipal CRM, plus the two web builds. Pure Dart
/// (`dart:io`, no packages). It reuses the app's own rules, so permissions
/// and status transitions are checked here exactly as in the app (FR-60).
///
/// Demo only: callers say who they are in the request, there is no real
/// sign-in. Firebase Authentication and security rules replace this
/// (ADR-0001). Never expose it to the internet.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import '../data/report_json.dart';
import '../data/report_repository.dart';
import '../data/seed_data.dart';
import '../domain/models.dart';
import '../domain/rules.dart';

const int _maxPhotoBytes = 8 * 1024 * 1024;
const int _maxJsonBytes = 64 * 1024;

/// How much of a body that is over its limit is still read and thrown away,
/// so the sender gets the 413 answer. Closing early resets the connection and
/// the sender sees only a lost connection (always so on Windows).
const int _maxDiscardedBytes = 4 * 1024 * 1024;
const int _maxStoredPhotos = 60;
const int _maxStoredPhotoBytes = 150 * 1024 * 1024;
const Set<String> _photoTypes = {'image/jpeg', 'image/png', 'image/webp'};

class _HttpError implements Exception {
  const _HttpError(this.status, this.code);
  final int status;
  final String code;
}

class _Photo {
  const _Photo(this.bytes, this.contentType);
  final Uint8List bytes;
  final String contentType;
}

class DemoServer {
  DemoServer({String? webRoot, void Function(String)? log})
    : _log = log ?? print {
    _webRoot = webRoot;
    _reset();
  }

  late final String? _webRoot;
  final void Function(String) _log;
  late ReportRepository _repo;
  final Map<String, _Photo> _photos = {};
  // Starts from the clock so a restarted server never repeats an old rev.
  int _rev = DateTime.now().millisecondsSinceEpoch;
  final Random _random = Random.secure();
  HttpServer? _server;

  int get port => _server!.port;

  void _reset() {
    _repo = ReportRepository(seed: seedReports(DateTime.now()));
    _photos.clear();
    _rev++;
  }

  Future<void> start({int port = 8080, bool lan = true}) async {
    final address = lan
        ? InternetAddress.anyIPv4
        : InternetAddress.loopbackIPv4;
    _server = await HttpServer.bind(address, port);
    _server!.listen(
      (request) => _handle(request).catchError((Object e) {
        _log('Request failed: $e');
      }),
      onError: (Object e) => _log('Server error: $e'),
    );
  }

  Future<void> stop() async => _server?.close(force: true);

  Future<void> _handle(HttpRequest request) async {
    final response = request.response;
    // No CORS headers: the app and the CRM are served from this server, so
    // other web pages cannot read or change the data (no cross-site calls).
    response.headers.set('x-content-type-options', 'nosniff');
    try {
      if (!_sameOrigin(request)) {
        _json(response, {'error': 'origin'}, status: HttpStatus.forbidden);
      } else if (request.uri.path.startsWith('/api/')) {
        await _api(request);
      } else {
        await _static(request);
      }
    } on RepoException catch (e) {
      _json(response, {'error': e.error.name}, status: HttpStatus.forbidden);
    } on _HttpError catch (e) {
      _safeJson(response, {'error': e.code}, e.status);
    } on FormatException catch (e) {
      _safeJson(response, {'error': 'badRequest'}, HttpStatus.badRequest);
      _log('Bad request ${request.uri.path}: ${e.message}');
    } on TypeError catch (e) {
      _safeJson(response, {'error': 'badRequest'}, HttpStatus.badRequest);
      _log('Bad request ${request.uri.path}: $e');
    } on StateError catch (e) {
      _safeJson(response, {'error': 'badRequest'}, HttpStatus.badRequest);
      _log('Bad request ${request.uri.path}: $e');
    } on Object catch (e) {
      _safeJson(response, {'error': 'server'}, 500);
      _log('Error on ${request.uri.path}: $e');
    }
    try {
      await response.close();
    } on Object catch (e) {
      _log('Could not finish the response: $e');
    }
  }

  /// A browser sends Origin; it must be this server. Native apps send none.
  bool _sameOrigin(HttpRequest request) {
    final origin = request.headers.value('origin');
    if (origin == null) return true;
    final host = request.headers.host;
    final port = request.headers.port;
    final originUri = Uri.tryParse(origin);
    return originUri != null &&
        originUri.host == host &&
        (originUri.hasPort ? originUri.port : 80) == port;
  }

  /// Writes an error, unless the response was already started.
  void _safeJson(HttpResponse response, Object body, int status) {
    try {
      _json(response, body, status: status);
    } on Object catch (e) {
      _log('Could not send the error: $e');
    }
  }

  // ---------------------------------------------------------------- API

  Future<void> _api(HttpRequest request) async {
    final segments = request.uri.pathSegments.skip(1).toList();
    final method = request.method;
    switch ((method, segments)) {
      case ('GET', ['state']):
        _state(request);
      case ('POST', ['reports']):
        await _submit(request);
      case ('POST', ['duplicates']):
        await _duplicates(request);
      case ('POST', ['reports', final id, 'status']):
        await _status(request, id);
      case ('POST', ['reports', final id, 'withdraw']):
        await _withdraw(request, id);
      case ('POST', ['reports', final id, 'hidden']):
        await _hidden(request, id);
      case ('POST', ['reports', final id, 'link']):
        await _link(request, id);
      case ('POST', ['reports', final id, 'unlink']):
        await _unlink(request, id);
      case ('POST', ['users', 'rename']):
        final body = await _body(request);
        final user = _user(body);
        if (!isValidDisplayName(user.displayName)) {
          throw const _HttpError(HttpStatus.badRequest, 'displayName');
        }
        _repo.renameOwner(user);
        _rev++;
        _json(request.response, {'ok': true});
      case ('POST', ['photos']):
        await _upload(request);
      case ('GET', ['photos', final id]):
        _photo(request.response, id);
      case ('POST', ['reset']):
        // Presenter control: only the Operator role may reset the demo.
        if (_user(await _body(request)).role != UserRole.operator) {
          throw const RepoException(RepoError.notAllowed);
        }
        _reset();
        _log('Demo data reset.');
        _json(request.response, {'ok': true});
      default:
        _json(request.response, {
          'error': 'notFound',
        }, status: HttpStatus.notFound);
    }
  }

  /// FR-60: each caller receives only what it may see.
  void _state(HttpRequest request) {
    final q = request.uri.queryParameters;
    final sinceRev = int.tryParse(q['rev'] ?? '') ?? -1;
    if (sinceRev == _rev) {
      _json(request.response, {'rev': _rev, 'unchanged': true});
      return;
    }
    final role = UserRole.values.where((r) => r.name == q['role']);
    final viewer = q['uid'] == null || role.isEmpty
        ? null
        : AppUser(id: q['uid']!, email: '', displayName: '', role: role.first);
    _json(request.response, {
      'rev': _rev,
      'reports': _repo.visibleTo(viewer).map(reportToJson).toList(),
      'public': _repo.cityReports().map(publicToJson).toList(),
    });
  }

  /// "Is this already reported?" A resident only receives their own reports
  /// (FR-60), so the server answers with public fields of other residents'
  /// open reports of the same category and street.
  Future<void> _duplicates(HttpRequest request) async {
    final body = await _body(request);
    final user = _user(body);
    final category = ReportCategory.values.where(
      (c) => c.name == body['category'],
    );
    if (category.isEmpty) {
      throw const _HttpError(HttpStatus.badRequest, 'category');
    }
    final found = _repo.possibleDuplicates(
      user,
      category: category.first,
      streetOrArea: (body['street'] as String?) ?? '',
    );
    _json(request.response, {
      'candidates': found.map(candidateToJson).toList(),
    });
  }

  Future<void> _submit(HttpRequest request) async {
    final body = await _body(request);
    final user = _user(body);
    final draft = draftFromJson(body['draft']! as Map<String, Object?>);
    _checkPhotos(draft.photos);
    final before = _repo.all.length;
    final report = _repo.submit(user, draft);
    if (_repo.all.length > before) {
      _rev++;
      _log(
        'New report ${report.id} from ${user.displayName}: '
        '${report.category.name}, ${report.streetOrArea}',
      );
    }
    _json(request.response, {'report': reportToJson(report)});
  }

  Future<void> _status(HttpRequest request, String id) async {
    final body = await _body(request);
    final to = ReportStatus.values.firstWhere((s) => s.name == body['to']);
    final report = _repo.changeStatus(
      _user(body),
      id,
      seenVersion: (body['seenVersion']! as num).toInt(),
      to: to,
      note: body['note'] as String?,
      reason: body['reason'] as String?,
    );
    _rev++;
    _log('Report $id is now ${to.name}.');
    _json(request.response, {'report': reportToJson(report)});
  }

  Future<void> _withdraw(HttpRequest request, String id) async {
    final body = await _body(request);
    final report = _repo.withdraw(_user(body), id);
    _rev++;
    _log('Report $id was withdrawn by its owner.');
    _json(request.response, {'report': reportToJson(report)});
  }

  Future<void> _link(HttpRequest request, String id) async {
    final body = await _body(request);
    final report = _repo.linkDuplicate(
      _user(body),
      id,
      originalId: body['originalId']! as String,
    );
    _rev++;
    _log('Report $id linked to ${report.duplicateOf}.');
    _json(request.response, {'report': reportToJson(report)});
  }

  Future<void> _unlink(HttpRequest request, String id) async {
    final body = await _body(request);
    final report = _repo.unlinkDuplicate(_user(body), id);
    _rev++;
    _log('Report $id unlinked.');
    _json(request.response, {'report': reportToJson(report)});
  }

  Future<void> _hidden(HttpRequest request, String id) async {
    final body = await _body(request);
    final report = _repo.setHidden(
      _user(body),
      id,
      hidden: body['hidden'] == true,
      reason: body['reason'] as String?,
    );
    _rev++;
    _json(request.response, {'report': reportToJson(report)});
  }

  /// Only photos uploaded here, or the built-in samples, may be attached.
  void _checkPhotos(List<ReportPhoto> photos) {
    for (final p in photos) {
      final url = p.url;
      if (url == null) continue;
      final id = url.split('/').last;
      if (url != '/api/photos/$id' || !_photos.containsKey(id)) {
        throw const RepoException(RepoError.invalidDraft);
      }
    }
  }

  Future<void> _upload(HttpRequest request) async {
    final type = request.headers.contentType?.mimeType ?? '';
    if (!_photoTypes.contains(type)) {
      throw const _HttpError(415, 'photoType');
    }
    final stored = _photos.values.fold<int>(0, (n, p) => n + p.bytes.length);
    if (_photos.length >= _maxStoredPhotos || stored > _maxStoredPhotoBytes) {
      throw const _HttpError(507, 'photoStorageFull');
    }
    final raw = await _readLimited(request, _maxPhotoBytes);
    // Privacy: drop EXIF/IPTC (GPS, device data) from JPEGs; a JPEG that
    // cannot be parsed is refused rather than stored with its metadata.
    final Uint8List bytes;
    if (type == 'image/jpeg') {
      final clean = stripJpegMetadata(raw);
      if (clean == null) throw const _HttpError(415, 'photoUnreadable');
      bytes = clean;
    } else {
      bytes = raw;
    }
    final id = _randomId();
    _photos[id] = _Photo(bytes, type);
    _json(request.response, {'id': id, 'url': '/api/photos/$id'});
  }

  /// 128-bit random id, so photo addresses cannot be guessed.
  String _randomId() =>
      [for (var i = 0; i < 16; i++) _random.nextInt(256)]
          .map((b) => b.toRadixString(16).padLeft(2, '0'))
          .join();

  Future<Uint8List> _readLimited(HttpRequest request, int limit) async {
    const tooLarge = _HttpError(413, 'tooLarge');
    if (request.contentLength > limit + _maxDiscardedBytes) throw tooLarge;
    final builder = BytesBuilder(copy: false);
    var received = 0;
    await for (final chunk in request) {
      received += chunk.length;
      if (received > limit + _maxDiscardedBytes) throw tooLarge;
      if (received > limit) {
        builder.clear(); // keep nothing of a body that will be refused
      } else {
        builder.add(chunk);
      }
    }
    if (received > limit) throw tooLarge;
    return builder.takeBytes();
  }

  void _photo(HttpResponse response, String id) {
    final photo = _photos[id];
    if (photo == null) {
      response.statusCode = HttpStatus.notFound;
      return;
    }
    response.headers
      ..contentType = ContentType.parse(photo.contentType)
      ..set('cache-control', 'max-age=3600');
    response.add(photo.bytes);
  }

  // ------------------------------------------------------------- helpers

  /// JSON bodies only (a browser must then ask first, so forms on other
  /// sites cannot post here), at most 64 KB.
  Future<Map<String, Object?>> _body(HttpRequest request) async {
    if (request.headers.contentType?.mimeType != 'application/json') {
      throw const _HttpError(415, 'jsonRequired');
    }
    final bytes = await _readLimited(request, _maxJsonBytes);
    final decoded = jsonDecode(utf8.decode(bytes));
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('JSON object expected');
    }
    return decoded;
  }

  AppUser _user(Map<String, Object?> body) {
    final json = body['user'];
    if (json is! Map<String, Object?>) {
      throw const RepoException(RepoError.notAllowed);
    }
    return userFromJson(json);
  }

  void _json(HttpResponse response, Object body, {int status = HttpStatus.ok}) {
    response
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(body));
  }

  // -------------------------------------------------------- static files

  static const Map<String, String> _types = {
    'html': 'text/html; charset=utf-8',
    'js': 'application/javascript',
    'mjs': 'application/javascript',
    'json': 'application/json',
    'css': 'text/css',
    'png': 'image/png',
    'jpg': 'image/jpeg',
    'svg': 'image/svg+xml',
    'ico': 'image/x-icon',
    'wasm': 'application/wasm',
    'otf': 'font/otf',
    'ttf': 'font/ttf',
    'frag': 'text/plain',
  };

  Future<void> _static(HttpRequest request) async {
    final root = _webRoot;
    final segments = request.uri.pathSegments;
    if (root == null || segments.isEmpty || segments.first.isEmpty) {
      _landing(request.response);
      return;
    }
    final app = segments.first;
    if (app != 'app' && app != 'crm') {
      request.response.statusCode = HttpStatus.notFound;
      return;
    }
    // Refuse any path that tries to leave the build folder. Segments are
    // already decoded, so an encoded "/" must be checked inside each one.
    final rest = segments.skip(1).where((s) => s.isNotEmpty).toList();
    final unsafe = rest.any(
      (s) =>
          s == '..' ||
          s == '.' ||
          s.contains('/') ||
          s.contains('\\') ||
          s.contains('\u0000'),
    );
    if (unsafe) {
      request.response.statusCode = HttpStatus.badRequest;
      return;
    }
    final base = Directory('$root/$app');
    if (!base.existsSync()) {
      request.response.statusCode = HttpStatus.notFound;
      request.response.write('Build the web apps first (tool/demo.sh).');
      return;
    }
    final basePath = base.resolveSymbolicLinksSync();
    var file = File(
      '$basePath/${rest.isEmpty ? 'index.html' : rest.join('/')}',
    );
    if (!file.existsSync()) file = File('$basePath/index.html');
    if (!file.existsSync()) {
      request.response.statusCode = HttpStatus.notFound;
      return;
    }
    final real = file.resolveSymbolicLinksSync();
    if (!real.startsWith('$basePath${Platform.pathSeparator}')) {
      request.response.statusCode = HttpStatus.notFound;
      return;
    }
    final ext = file.path.split('.').last;
    request.response.headers.set(
      'content-type',
      _types[ext] ?? 'application/octet-stream',
    );
    await request.response.addStream(File(real).openRead());
  }

  void _landing(HttpResponse response) {
    response.headers.contentType = ContentType.html;
    response.write('''<!doctype html><html><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>FixMyCity demo</title>
<style>body{font-family:system-ui;background:#F6F5FE;color:#1C1B2E;
max-width:560px;margin:40px auto;padding:0 16px}a{display:block;
background:#6D4AE0;color:#fff;padding:16px;border-radius:14px;
margin:12px 0;text-decoration:none;font-weight:700}</style></head><body>
<h1>FixMyCity demo</h1><p>Course project with a simulated municipality.</p>
<a href="/app/">Resident app (open on a phone or a narrow window)</a>
<a href="/crm/">Municipal CRM (for the 106 service and the municipality)</a>
</body></html>''');
  }
}

/// Removes metadata from a JPEG: APP1 (EXIF/XMP, can hold GPS), APP13
/// (IPTC), comments, and anything after the end-of-image marker (phones may
/// append a second image with its own EXIF there). Returns null when the
/// data is not a JPEG this function can parse, so the caller can refuse it.
Uint8List? stripJpegMetadata(Uint8List data) {
  if (data.length < 4 || data[0] != 0xFF || data[1] != 0xD8) return null;
  final out = BytesBuilder(copy: false)..add([0xFF, 0xD8]);
  var i = 2;
  while (i + 4 <= data.length) {
    if (data[i] != 0xFF) return null;
    final marker = data[i + 1];
    if (marker == 0xDA) return _copyScan(data, i, out);
    final length = (data[i + 2] << 8) | data[i + 3];
    final end = i + 2 + length;
    if (length < 2 || end > data.length) return null;
    final isMetadata = marker == 0xE1 || marker == 0xED || marker == 0xFE;
    if (!isMetadata) out.add(Uint8List.sublistView(data, i, end));
    i = end;
  }
  return null;
}

/// Copies from the start of scan up to and including the first end-of-image
/// marker. Inside scan data 0xFF is always followed by 0x00 or a restart
/// marker, so the first FF D9 is the real end.
Uint8List? _copyScan(Uint8List data, int start, BytesBuilder out) {
  for (var j = start + 2; j + 1 < data.length; j++) {
    if (data[j] == 0xFF && data[j + 1] == 0xD9) {
      out.add(Uint8List.sublistView(data, start, j + 2));
      return out.takeBytes();
    }
  }
  return null;
}
