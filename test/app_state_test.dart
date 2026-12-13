import 'package:fixmycity/app.dart';
import 'package:fixmycity/data/auth_service.dart';
import 'package:fixmycity/data/seed_data.dart';
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/l10n/strings_ar.dart';
import 'package:fixmycity/l10n/strings_en.dart';
import 'package:fixmycity/l10n/strings_he.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('accounts (FR-01, FR-02, FR-05, FR-06)', () {
    late AuthService auth;
    setUp(() => auth = AuthService(seedAccounts()));

    test('a wrong password gives the same error as an unknown email', () {
      expect(auth.signIn(demoResidentEmail, 'nope').errors, {
        AccountError.wrongCredentials,
      });
      expect(auth.signIn('who@example.com', 'x').errors, {
        AccountError.wrongCredentials,
      });
      expect(auth.signIn(demoResidentEmail, demoResidentPassword).isOk, isTrue);
    });

    test('registration checks every field and creates a Resident', () {
      final bad = auth.register(
        displayName: 'A',
        email: 'not-an-email',
        password: 'short',
      );
      expect(bad.errors, {
        AccountError.displayNameLength,
        AccountError.emailFormat,
        AccountError.passwordLength,
      });
      final taken = auth.register(
        displayName: 'Dana',
        email: demoResidentEmail,
        password: 'long enough',
      );
      expect(taken.errors, {AccountError.emailTaken});
      final ok = auth.register(
        displayName: 'Noa',
        email: 'noa@example.com',
        password: 'long enough',
      );
      expect(ok.user!.role, UserRole.resident);
    });

    test('rename keeps 2 to 40 characters', () {
      expect(auth.rename(demoResident, ' '), isNull);
      expect(auth.rename(demoResident, 'Dana L.')!.displayName, 'Dana L.');
    });
  });

  group('app state', () {
    test('Updated markers count and clear on opening (FR-36)', () {
      final state = createDemoState(now: DateTime(2026, 12, 3));
      state.signedIn(demoResident);
      expect(state.updatedCount, 1);
      final r1 = state.repository.reportFor(demoResident, 'R-1');
      state.markSeen(r1);
      expect(state.updatedCount, 0);
    });

    test('a Resident\'s own Withdraw adds no marker (FR-36, D-142)', () {
      final state = createDemoState(now: DateTime(2026, 12, 3));
      state.signedIn(demoResident);
      final submitted = state.repository
          .myReports(demoResident)
          .firstWhere((r) => r.status == ReportStatus.submitted);
      state.markSeen(submitted);
      final before = state.updatedCount;
      final withdrawn = state.repository.withdraw(demoResident, submitted.id);
      expect(withdrawn.status, ReportStatus.withdrawn);
      expect(state.isUpdated(withdrawn), isFalse);
      expect(state.updatedCount, before);
    });

    test('an Operator status change still adds a marker (FR-36)', () {
      final state = createDemoState(now: DateTime(2026, 12, 3));
      state.signedIn(demoResident);
      final submitted = state.repository
          .myReports(demoResident)
          .firstWhere((r) => r.status == ReportStatus.submitted);
      state.markSeen(submitted);
      final changed = state.repository.changeStatus(
        demoOperator,
        submitted.id,
        seenVersion: submitted.version,
        to: ReportStatus.inReview,
      );
      expect(state.isUpdated(changed), isTrue);
    });

    test('Operators and Guests have no markers', () {
      final state = createDemoState(now: DateTime(2026, 12, 3));
      expect(state.updatedCount, 0);
      state.signedIn(demoOperator);
      expect(state.updatedCount, 0);
    });

    test('Decline switches AI off; switching on asks again (FR-23)', () {
      final state = createDemoState();
      state.answerAiExplanation(accepted: true);
      expect(state.aiExplanationAccepted, isTrue);
      state.setAiEnabled(true);
      expect(state.aiExplanationAccepted, isFalse);
      state.answerAiExplanation(accepted: false);
      expect(state.aiEnabled, isFalse);
    });

    test('renaming updates the name Operators see (FR-06, FR-44)', () {
      final state = createDemoState(now: DateTime(2026, 12, 3));
      state.signedIn(demoResident);
      expect(state.rename('Dana K.'), isTrue);
      expect(
        state.repository.reportFor(demoOperator, 'R-1').ownerName,
        'Dana K.',
      );
      expect(state.rename('x'), isFalse);
    });

    test('AI consent does not carry over to another account (FR-23)', () {
      final state = createDemoState();
      state.signedIn(demoResident);
      state.answerAiExplanation(accepted: true);
      state.signOut();
      state.signedIn(otherResident);
      expect(state.aiEnabled, isTrue);
      expect(state.aiExplanationAccepted, isFalse);
    });

    test('sign out returns to Guest (FR-03)', () {
      final state = createDemoState();
      state.signedIn(demoResident);
      state.signOut();
      expect(state.isGuest, isTrue);
    });
  });

  group('languages (FR-07, FR-64)', () {
    test('device language is used when supported, else English', () {
      expect(AppLanguage.fromDevice(const Locale('he')), AppLanguage.he);
      expect(AppLanguage.fromDevice(const Locale('fr')), AppLanguage.en);
    });

    test('dates use digits 0 to 9 in every language', () {
      final d = DateTime(2026, 11, 13, 10, 5);
      expect(const Strings(AppLanguage.en).dateTime(d), '13 Nov 2026, 10:05');
      expect(const Strings(AppLanguage.ar).date(d), '13 نوفمبر 2026');
      expect(const Strings(AppLanguage.he).date(d), '13 נוב׳ 2026');
    });

    test('Arabic and Hebrew have every English key (FR-61)', () {
      expect(stringsAr.keys.toSet(), stringsEn.keys.toSet());
      expect(stringsHe.keys.toSet(), stringsEn.keys.toSet());
    });

    test('category names are translated (FR-61)', () {
      for (final lang in [AppLanguage.ar, AppLanguage.he]) {
        final s = Strings(lang);
        for (final c in ReportCategory.values) {
          expect(
            s.category(c),
            isNot(const Strings(AppLanguage.en).category(c)),
          );
        }
      }
    });
  });
}
