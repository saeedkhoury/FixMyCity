import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixmycity/data/photo_metadata.dart';
import 'package:fixmycity/data/report_gateway.dart';
import 'package:fixmycity/data/report_repository.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/server/demo_server.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'photo_samples.dart';

ReportDraft _draft(String id, List<ReportPhoto> photos) => ReportDraft(
  submissionId: id,
  photos: photos,
  category: ReportCategory.roadAndPotholes,
  locationText: null,
  coordinates: '32.79, 35.53',
  streetOrArea: 'HaGalil Street',
  description: 'Pothole by the pharmacy.',
  ai: const AiRecord(),
);

/// Size of the demo data, so the tests do not break when it grows.
final int _seedCount = seedReports(DateTime.now()).length;

void main() {
  late DemoServer server;
  late RemoteGateway app; // the resident's phone
  late RemoteGateway crm; // the municipal console

  setUp(() async {
    server = DemoServer(log: (_) {});
    await server.start(port: 0, lan: false);
    final base = Uri.parse('http://127.0.0.1:${server.port}');
    app = RemoteGateway(base)..setViewer(demoResident);
    crm = RemoteGateway(base)..setViewer(demoOperator);
    await app.refresh();
    await crm.refresh();
  });

  tearDown(() async {
    app.dispose();
    crm.dispose();
    await server.stop();
  });

  test('a report sent from the app reaches the CRM', () async {
    final sent = await app.submit(
      demoResident,
      _draft('s-1', [samplePhotos.first]),
    );
    await crm.refresh();
    final inCrm = crm.cache.reportFor(demoOperator, sent.id);
    expect(inCrm.ownerName, demoResident.displayName);
    expect(inCrm.coordinates, '32.79, 35.53');
    expect(crm.cache.allReports(demoOperator), hasLength(_seedCount + 1));
  });

  test(
    'a resident finds duplicates they cannot see in their own list',
    () async {
      // The server sends a resident only their own reports (FR-60), so the
      // question "is this already reported?" must be answered by the server.
      expect(
        app.cache.myReports(demoResident).map((r) => r.id),
        isNot(contains('R-4')),
      );
      final found = await app.possibleDuplicates(
        demoResident,
        category: ReportCategory.sidewalks,
        streetOrArea: 'Ha-Yarden Street',
      );
      expect(found.map((c) => c.id), contains('R-4'));
      expect(found.firstWhere((c) => c.id == 'R-4').reportCount, 4);
    },
  );

  test(
    'a duplicate sent from the app shows in the CRM under the original',
    () async {
      final sent = await app.submit(
        demoResident,
        ReportDraft(
          submissionId: 's-dup',
          photos: [samplePhotos.first],
          category: ReportCategory.sidewalks,
          locationText: null,
          coordinates: '32.79, 35.53',
          streetOrArea: 'Ha-Yarden Street',
          description: 'Same broken paving.',
          ai: const AiRecord(),
          duplicateOf: 'R-4',
        ),
      );
      expect(sent.duplicateOf, 'R-4');
      await crm.refresh();
      final issues = crm.cache.issuesByPriority(demoOperator);
      final group = issues.firstWhere((g) => g.original.id == 'R-4');
      expect(group.duplicates.map((r) => r.id), contains(sent.id));
      expect(
        group.duplicates.map((r) => r.ownerName),
        contains(demoResident.displayName),
      );
      expect(group.reportCount, 5);
    },
  );

  test(
    'the owner of the original gets the true duplicate count live',
    () async {
      final omar = RemoteGateway(Uri.parse('http://127.0.0.1:${server.port}'))
        ..setViewer(otherResident);
      await omar.refresh();
      // Omar's cache holds only his own reports, yet the count is the true one.
      expect(
        omar.cache.myReports(otherResident).map((r) => r.id),
        isNot(contains('R-6')),
      );
      var r4 = omar.cache.reportFor(otherResident, 'R-4');
      expect(r4.duplicateCount, 3);

      await app.submit(
        demoResident,
        ReportDraft(
          submissionId: 's-live',
          photos: [samplePhotos.first],
          category: ReportCategory.sidewalks,
          locationText: null,
          coordinates: '32.79, 35.53',
          streetOrArea: 'Ha-Yarden Street',
          description: 'Same paving.',
          ai: const AiRecord(),
          duplicateOf: 'R-4',
        ),
      );
      await omar.refresh();
      r4 = omar.cache.reportFor(otherResident, 'R-4');
      expect(r4.duplicateCount, 4);
      expect(r4.linked, hasLength(4));
      omar.dispose();
    },
  );

  test('a status set in the CRM reaches the resident with the note', () async {
    final r2 = crm.cache.reportFor(demoOperator, 'R-2');
    await crm.changeStatus(
      demoOperator,
      'R-2',
      seenVersion: r2.version,
      to: ReportStatus.inReview,
      note: 'A team is on the way.',
    );
    await app.refresh();
    final mine = app.cache.reportFor(demoResident, 'R-2');
    expect(mine.status, ReportStatus.inReview);
    expect(mine.history.last.note, 'A team is on the way.');
  });

  test(
    'a link set in the CRM reaches the resident and can be undone',
    () async {
      final sent = await app.submit(
        demoResident,
        _draft('s-link', [samplePhotos.first]),
      );
      await crm.refresh();
      await crm.linkDuplicate(demoOperator, sent.id, originalId: 'R-4');
      await crm.refresh();
      expect(crm.cache.reportFor(demoOperator, sent.id).duplicateOf, 'R-4');

      await app.refresh();
      expect(app.cache.reportFor(demoResident, sent.id).duplicateOf, 'R-4');

      await crm.unlinkDuplicate(demoOperator, sent.id);
      await app.refresh();
      expect(app.cache.reportFor(demoResident, sent.id).duplicateOf, isNull);
    },
  );

  test('a resident cannot link duplicates on the server', () async {
    final sent = await app.submit(
      demoResident,
      _draft('s-nolink', [samplePhotos.first]),
    );
    expect(
      () => app.linkDuplicate(demoResident, sent.id, originalId: 'R-4'),
      throwsA(isA<RepoException>()),
    );
  });

  test('a resident receives only their own reports (FR-38, FR-60)', () {
    final mine = app.cache.myReports(demoResident);
    expect(mine.map((r) => r.ownerId).toSet(), {demoResident.id});
    expect(
      () => app.cache.reportFor(demoResident, 'R-4'),
      throwsA(isA<RepoException>()),
    );
    expect(app.cache.cityReports(), hasLength(_seedCount));
  });

  test('a retried submission creates one report (FR-19)', () async {
    final draft = _draft('s-same', [samplePhotos.first]);
    final a = await app.submit(demoResident, draft);
    final b = await app.submit(demoResident, draft);
    expect(b.id, a.id);
    await crm.refresh();
    expect(crm.cache.allReports(demoOperator), hasLength(_seedCount + 1));
  });

  test('the server refuses a stale status change (FR-50)', () async {
    final seen = crm.cache.reportFor(demoOperator, 'R-5').version;
    await crm.changeStatus(
      demoOperator,
      'R-5',
      seenVersion: seen,
      to: ReportStatus.inReview,
    );
    expect(
      crm.changeStatus(
        demoOperator,
        'R-5',
        seenVersion: seen,
        to: ReportStatus.inReview,
      ),
      throwsA(
        isA<RepoException>().having(
          (e) => e.error,
          'error',
          RepoError.staleReport,
        ),
      ),
    );
  });

  test('a resident withdraws a Submitted report and the CRM sees it', () async {
    await app.withdraw(demoResident, 'R-2');
    await crm.refresh();
    final inCrm = crm.cache.reportFor(demoOperator, 'R-2');
    expect(inCrm.status, ReportStatus.withdrawn);
    expect(inCrm.history.last.actor, HistoryActor.resident);
  });

  test('withdrawing is refused once review has started or by others', () async {
    expect(
      app.withdraw(demoResident, 'R-1'), // already In Progress
      throwsA(isA<RepoException>()),
    );
    expect(
      app.withdraw(demoOperator, 'R-2'), // operators do not withdraw
      throwsA(isA<RepoException>()),
    );
  });

  test('a duplicate shows its original status and category', () async {
    await crm.linkDuplicate(demoOperator, 'R-2', originalId: 'R-1');
    await app.refresh();
    final original = app.cache
        .reportFor(demoResident, 'R-2')
        .linked
        .firstWhere((l) => l.isOriginal);
    expect(original.status, ReportStatus.inProgress);
    expect(original.category, ReportCategory.roadAndPotholes);
  });

  test('a joined report carries the status of its original (FR-55)', () async {
    final sent = await app.submit(
      demoResident,
      ReportDraft(
        submissionId: 's-joined',
        photos: [samplePhotos.first],
        category: ReportCategory.sidewalks,
        locationText: 'Near the school',
        coordinates: null,
        streetOrArea: 'Ha-Yarden Street',
        description: '',
        ai: const AiRecord(),
        duplicateOf: 'R-4',
      ),
    );
    expect(followedStatus(sent), ReportStatus.inReview);
    final original = crm.cache.reportFor(demoOperator, 'R-4');
    await crm.changeStatus(
      demoOperator,
      'R-4',
      seenVersion: original.version,
      to: ReportStatus.resolved,
    );
    await app.refresh();
    final mine = app.cache.reportFor(demoResident, sent.id);
    expect(followedStatus(mine), ReportStatus.resolved);
    expect(mine.status, ReportStatus.submitted);
  });

  test('a resident cannot change a status on the server', () {
    expect(
      app.changeStatus(
        demoResident,
        'R-2',
        seenVersion: 1,
        to: ReportStatus.inReview,
      ),
      throwsA(isA<RepoException>()),
    );
  });

  test('an uploaded photo is attached and served without EXIF', () async {
    final jpeg = Uint8List.fromList([
      0xFF, 0xD8, //
      0xFF, 0xE1, 0x00, 0x06, 0x45, 0x78, 0x69, 0x66, // APP1 "Exif"
      0xFF, 0xDA, 0x00, 0x02, 0x11, 0x22, 0xFF, 0xD9, // scan + end
    ]);
    final photo = await app.uploadPhoto(jpeg, 'image/jpeg');
    expect(photo.url, startsWith('/api/photos/'));
    final sent = await app.submit(demoResident, _draft('s-photo', [photo]));
    expect(sent.photos.single.url, photo.url);
    expect(stripJpegMetadata(jpeg), isNot(contains(0xE1)));
  });

  test('a photo address that was not uploaded is refused', () {
    const fake = ReportPhoto.uploaded(id: 'x', url: '/api/photos/P-999');
    expect(
      app.submit(demoResident, _draft('s-fake', [fake])),
      throwsA(isA<RepoException>()),
    );
  });

  test('reset puts the demo data back', () async {
    await app.submit(demoResident, _draft('s-2', [samplePhotos.first]));
    await crm.resetDemo();
    expect(crm.cache.allReports(demoOperator), hasLength(_seedCount));
  });

  test('an unreachable server is reported as offline (FR-20)', () async {
    final offline = RemoteGateway(
      Uri.parse('http://127.0.0.1:1'),
      timeout: const Duration(seconds: 2),
    );
    addTearDown(offline.dispose);
    await offline.refresh();
    expect(offline.isLive, isFalse);
    expect(
      offline.submit(demoResident, _draft('s-off', [samplePhotos.first])),
      throwsA(isA<GatewayOfflineException>()),
    );
  });

  group('security (review fixes)', () {
    Future<HttpClientResponse> raw(
      String method,
      String path, {
      String? body,
      String contentType = 'application/json',
      String? origin,
    }) async {
      final client = HttpClient();
      addTearDown(client.close);
      final request = await client.openUrl(
        method,
        Uri.parse('http://127.0.0.1:${server.port}$path'),
      );
      request.headers.set('content-type', contentType);
      if (origin != null) request.headers.set('origin', origin);
      if (body != null) request.write(body);
      return request.close();
    }

    test('an encoded path cannot leave the web folder', () async {
      final dir = await Directory.systemTemp.createTemp('fmc');
      addTearDown(() => dir.delete(recursive: true));
      await Directory('${dir.path}/web/app').create(recursive: true);
      await File('${dir.path}/web/app/index.html').writeAsString('app');
      await File('${dir.path}/secret.txt').writeAsString('secret');
      final web = DemoServer(webRoot: '${dir.path}/web', log: (_) {});
      await web.start(port: 0, lan: false);
      addTearDown(web.stop);
      final client = HttpClient();
      addTearDown(client.close);
      for (final path in [
        '/app/..%2F..%2Fsecret.txt',
        '/app/%2E%2E/%2E%2E/secret.txt',
      ]) {
        final request = await client.getUrl(
          Uri.parse('http://127.0.0.1:${web.port}$path'),
        );
        final response = await request.close();
        final text = await utf8.decodeStream(response);
        expect(text, isNot(contains('secret')), reason: path);
      }
    });

    test('a form post from another site cannot reset the demo', () async {
      final plain = await raw(
        'POST',
        '/api/reset',
        body: '{}',
        contentType: 'text/plain',
      );
      expect(plain.statusCode, 415);
      final foreign = await raw(
        'GET',
        '/api/state?role=operator&uid=x',
        origin: 'http://evil.example',
      );
      expect(foreign.statusCode, 403);
      expect(foreign.headers.value('access-control-allow-origin'), isNull);
    });

    test('only an operator may reset the demo', () {
      expect(app.resetDemo(), throwsA(isA<RepoException>()));
    });

    test('photo ids cannot be guessed', () async {
      final photo = await app.uploadPhoto(pngPhoto(), 'image/png');
      expect(photo.id, matches(RegExp(r'^[0-9a-f]{32}$')));
    });

    test('a stored PNG and WebP hold no metadata (NFR-V1)', () async {
      for (final (bytes, type) in [
        (pngPhoto(extra: [pngChunk('eXIf', secret)]), 'image/png'),
        (webpPhoto(extra: [webpChunk('EXIF', secret)]), 'image/webp'),
      ]) {
        final photo = await app.uploadPhoto(bytes, type);
        final served = await http.get(Uri.parse(app.photoUrl(photo.url!)));
        expect(served.statusCode, 200);
        expect(latin1.decode(served.bodyBytes), isNot(contains(secretText)));
      }
    });

    test('a JPEG that cannot be parsed is refused, not stored', () {
      expect(
        app.uploadPhoto(Uint8List.fromList([0xFF, 0xD8, 0x00]), 'image/jpeg'),
        throwsA(isA<RepoException>()),
      );
    });

    test('a huge JSON body is refused', () async {
      final response = await raw(
        'POST',
        '/api/reports',
        body: 'x' * (70 * 1024),
      );
      expect(response.statusCode, 413);
    });

    test('one resident cannot replay another resident\'s submission', () async {
      final draft = _draft('shared-id', [samplePhotos.first]);
      final mine = await app.submit(demoResident, draft);
      final theirs = await app.submit(otherResident, draft);
      expect(theirs.id, isNot(mine.id));
      expect(theirs.ownerId, otherResident.id);
    });
  });
}
