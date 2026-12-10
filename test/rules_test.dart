import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/domain/rules.dart';
import 'package:flutter_test/flutter_test.dart';

ReportDraft _draft({
  List<ReportPhoto> photos = const [
    ReportPhoto(
      id: 'p',
      scene: ReportCategory.other,
      aiCategory: ReportCategory.other,
    ),
  ],
  ReportCategory? category = ReportCategory.other,
  String? locationText = 'Near the school',
  String? coordinates,
  String street = 'Herzl Street',
  String description = '',
}) => ReportDraft(
  submissionId: 's',
  photos: photos,
  category: category,
  locationText: locationText,
  coordinates: coordinates,
  streetOrArea: street,
  description: description,
  ai: const AiRecord(),
);

void main() {
  group('status transitions (FR-46, FR-49)', () {
    test('allows only the PRD transitions', () {
      expect(nextStatuses(ReportStatus.submitted), [ReportStatus.inReview]);
      expect(
        canTransition(ReportStatus.inReview, ReportStatus.rejected),
        isTrue,
      );
      expect(
        canTransition(ReportStatus.submitted, ReportStatus.resolved),
        isFalse,
      );
      expect(
        canTransition(ReportStatus.inProgress, ReportStatus.inReview),
        isFalse,
      );
    });

    test('final statuses have no next status', () {
      for (final s in [
        ReportStatus.resolved,
        ReportStatus.rejected,
        ReportStatus.duplicate,
        ReportStatus.withdrawn,
      ]) {
        expect(isFinal(s), isTrue, reason: s.name);
      }
    });
  });

  group('draft validation (FR-17)', () {
    test('a complete draft is valid', () {
      expect(validateDraft(_draft()), isEmpty);
    });

    test('names every missing field', () {
      final errors = validateDraft(
        _draft(photos: [], category: null, locationText: '   ', street: ' '),
      );
      expect(errors, {
        DraftField.photo,
        DraftField.category,
        DraftField.location,
        DraftField.streetOrArea,
      });
    });

    test('a detected position is enough without typed text', () {
      final draft = _draft(locationText: null, coordinates: '32.79, 35.53');
      expect(validateDraft(draft), isEmpty);
    });

    test('a description over 500 characters is refused', () {
      final draft = _draft(description: 'x' * 501);
      expect(validateDraft(draft), {DraftField.description});
    });
  });

  group('account fields (FR-01)', () {
    test('display name must be 2 to 40 characters', () {
      expect(isValidDisplayName('A'), isFalse);
      expect(isValidDisplayName('Al'), isTrue);
      expect(isValidDisplayName('x' * 41), isFalse);
    });

    test('email format', () {
      expect(isValidEmail('dana@example.com'), isTrue);
      expect(isValidEmail('dana@'), isFalse);
    });
  });
}
