/// Interface text in English, Arabic and Hebrew (FR-61). A missing key falls
/// back to English so a screen never shows a raw key.
library;

import 'package:flutter/widgets.dart';

import '../domain/models.dart';
import 'strings_ar.dart';
import 'strings_en.dart';
import 'strings_he.dart';

enum AppLanguage {
  en('en', 'English'),
  ar('ar', 'العربية'),
  he('he', 'עברית');

  const AppLanguage(this.code, this.nativeName);
  final String code;
  final String nativeName;

  bool get isRtl => this != AppLanguage.en;
  Locale get locale => Locale(code);

  /// FR-07: the device language when it is one of the three, else English.
  static AppLanguage fromDevice(Locale? device) => AppLanguage.values
      .firstWhere((l) => l.code == device?.languageCode, orElse: () => en);
}

class Strings {
  const Strings(this.language);
  final AppLanguage language;

  Map<String, String> get _table => switch (language) {
    AppLanguage.en => stringsEn,
    AppLanguage.ar => stringsAr,
    AppLanguage.he => stringsHe,
  };

  /// Looks up [key] and fills `{name}` placeholders from [args].
  String t(String key, [Map<String, Object> args = const {}]) {
    var text = _table[key] ?? stringsEn[key] ?? key;
    args.forEach((name, value) => text = text.replaceAll('{$name}', '$value'));
    return text;
  }

  String category(ReportCategory c) => t('cat.${c.name}');
  String status(ReportStatus s) => t('status.${s.name}');

  static const List<String> _monthsEn = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  static const List<String> _monthsAr = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', //
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
  static const List<String> _monthsHe = [
    'ינו׳', 'פבר׳', 'מרץ', 'אפר׳', 'מאי', 'יוני', //
    'יולי', 'אוג׳', 'ספט׳', 'אוק׳', 'נוב׳', 'דצמ׳',
  ];

  /// FR-64: digits 0 to 9 in every language, month names per language.
  String date(DateTime d) {
    final months = switch (language) {
      AppLanguage.en => _monthsEn,
      AppLanguage.ar => _monthsAr,
      AppLanguage.he => _monthsHe,
    };
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String dateTime(DateTime d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${date(d)}, ${two(d.hour)}:${two(d.minute)}';
  }
}
