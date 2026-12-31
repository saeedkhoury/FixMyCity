/// How one changed field of an edit reads in a report's history (FR-39).
library;

import '../domain/models.dart';
import '../l10n/strings.dart';
import 'widgets.dart';

/// "Description: from “a” to “b”". Coordinates are named only for an
/// [operator] (FR-44); a replaced photo is not kept, so it has no values.
String describeFieldChange(
  Strings s,
  FieldChange change, {
  required bool operator,
}) {
  final field = s.t('edit.field.${change.field.name}');
  final hasValues =
      change.field != EditField.photos &&
      (operator || change.field != EditField.position);
  if (!hasValues) return s.t('edit.changed', {'field': field});

  final from = _value(s, change.field, change.from);
  final to = _value(s, change.field, change.to);
  if (from == null && to == null) return s.t('edit.changed', {'field': field});
  if (from == null) return s.t('edit.added', {'field': field, 'to': to!});
  if (to == null) return s.t('edit.cleared', {'field': field, 'from': from});
  return s.t('edit.fromTo', {'field': field, 'from': from, 'to': to});
}

String? _value(Strings s, EditField field, String? stored) {
  if (stored == null) return null;
  if (field != EditField.category) return userText(stored);
  final category = ReportCategory.values.where((c) => c.name == stored);
  return category.isEmpty ? stored : s.category(category.first);
}
