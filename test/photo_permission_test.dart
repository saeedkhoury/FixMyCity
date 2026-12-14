import 'package:fixmycity/app.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/ui/screens/new_report_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a refused camera or library permission is recognised (FR-11)', () {
    const codes = [
      'camera_access_denied',
      'camera_access_restricted',
      'photo_access_denied',
      'photo_access_restricted',
    ];
    for (final code in codes) {
      expect(
        isPhotoPermissionDenied(PlatformException(code: code)),
        isTrue,
        reason: code,
      );
    }
  });

  test('other failures are not taken for a refused permission (FR-12)', () {
    expect(
      isPhotoPermissionDenied(PlatformException(code: 'invalid_image')),
      isFalse,
    );
    expect(isPhotoPermissionDenied(const FormatException('bad')), isFalse);
    expect(isPhotoPermissionDenied(Exception('offline')), isFalse);
  });

  test('the permission message says how to allow access, in every language '
      '(AC-08.1)', () {
    for (final language in AppLanguage.values) {
      final s = createDemoState(
        now: DateTime(2026, 12, 3, 12),
        language: language,
      ).strings;
      final message = s.t('new.photoPermission');
      expect(message, isNot('new.photoPermission'), reason: '$language');
      expect(message, isNot(s.t('new.photoFailed')), reason: '$language');
    }
  });
}
