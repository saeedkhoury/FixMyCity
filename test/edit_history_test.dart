// How an edit reads in the history (FR-39), in the three languages.
import 'package:fixmycity/domain/models.dart';
import 'package:fixmycity/l10n/strings.dart';
import 'package:fixmycity/ui/edit_history.dart';
import 'package:flutter_test/flutter_test.dart';

String _read(
  FieldChange change, {
  AppLanguage language = AppLanguage.en,
  bool operator = false,
}) => describeFieldChange(
  Strings(language),
  change,
  operator: operator,
).replaceAll(RegExp('[\u2068\u2069]'), '');

void main() {
  test('both values, an added one and a removed one', () {
    const field = EditField.description;
    expect(
      _read(const FieldChange(field, from: 'a', to: 'b')),
      'Description: from “a” to “b”',
    );
    expect(_read(const FieldChange(field, to: 'b')), 'Description: added “b”');
    expect(
      _read(const FieldChange(field, from: 'a')),
      'Description: removed “a”',
    );
  });

  test('a category is named in the reader\'s language', () {
    const change = FieldChange(
      EditField.category,
      from: 'streetlights',
      to: 'other',
    );
    expect(_read(change), 'Category: from “Streetlights” to “Other”');
    for (final language in [AppLanguage.ar, AppLanguage.he]) {
      final text = _read(change, language: language);
      expect(text, contains(Strings(language).category(ReportCategory.other)));
      expect(text, isNot(contains('streetlights')));
    }
  });

  test('photos never have values, positions only for an Operator', () {
    expect(_read(const FieldChange(EditField.photos)), 'Photos changed');
    const moved = FieldChange(EditField.position, from: '1, 2', to: '3, 4');
    expect(_read(moved), 'Position on the map changed');
    expect(_read(moved, operator: true), contains('“3, 4”'));
  });
}
