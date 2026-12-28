/// AI category suggestion (FR-24 to FR-29). The real provider is undecided
/// (PRD OQ-05, ADR-0003), so [SimulatedAiService] answers in the demo. A real
/// one is another [AiService] that asks the team's server; the app never holds
/// a provider key. Only the photo is passed in: no name, email, location or
/// description (FR-31).
library;

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/models.dart';
import '../domain/rules.dart';

/// The outcome of one analysis: a category, or none (FR-25, FR-29).
class AiOutcome {
  const AiOutcome(this.category);

  /// NFR-S4: a provider's answer counts only when it is exactly the name of
  /// one of the six categories. Everything else is "No Suggestion".
  AiOutcome.fromAnswer(String? answer)
    : category = ReportCategory.values.asNameMap()[answer];

  static const AiOutcome none = AiOutcome(null);

  final ReportCategory? category;
  bool get hasSuggestion => category != null;
}

abstract class AiService {
  Future<AiOutcome> suggestCategory(ReportPhoto photo);
}

/// Stands between the app and any provider, so that every provider fails the
/// same way: no connection, an error or no answer within [timeLimit] becomes
/// "No Suggestion" and the Resident chooses the category (FR-28, FR-29).
class AiGuard implements AiService {
  AiGuard(this.provider, {this.timeLimit = aiTimeLimit});

  final AiService provider;
  final Duration timeLimit;

  /// Set to false to demonstrate the "AI unavailable" path (MK-04).
  bool available = true;

  @override
  Future<AiOutcome> suggestCategory(ReportPhoto photo) async {
    if (!available) return AiOutcome.none;
    try {
      return await provider.suggestCategory(photo).timeout(timeLimit);
    } on Object catch (e) {
      // Only the kind of error: its text could hold an address or an answer.
      debugPrint('No AI suggestion: ${e.runtimeType}');
      return AiOutcome.none;
    }
  }
}

/// A fixed answer per sample photo, after a short delay.
class SimulatedAiService implements AiService {
  SimulatedAiService({this.delay = const Duration(milliseconds: 1400)});

  final Duration delay;

  @override
  Future<AiOutcome> suggestCategory(ReportPhoto photo) =>
      Future.delayed(delay, () => AiOutcome(photo.aiCategory));
}
