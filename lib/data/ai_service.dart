/// Simulated AI category suggestion (FR-24 to FR-29). The real AI provider is
/// undecided (PRD OQ-05), so the demo returns a fixed answer per sample photo
/// after a short delay. Only the photo is passed in: no name, email, location
/// or description (FR-31).
library;

import 'dart:async';

import '../domain/models.dart';
import '../domain/rules.dart';

/// The outcome of one analysis: a category, or none (FR-25, FR-29).
class AiOutcome {
  const AiOutcome(this.category);
  final ReportCategory? category;
  bool get hasSuggestion => category != null;
}

abstract class AiService {
  Future<AiOutcome> suggestCategory(ReportPhoto photo);
}

class SimulatedAiService implements AiService {
  SimulatedAiService({
    this.delay = const Duration(milliseconds: 1400),
    this.available = true,
  });

  final Duration delay;

  /// Set to false to demonstrate the "AI unavailable" path (MK-04).
  bool available;

  @override
  Future<AiOutcome> suggestCategory(ReportPhoto photo) async {
    try {
      return await Future<AiOutcome>.delayed(delay, () {
        if (!available) return const AiOutcome(null);
        return AiOutcome(photo.aiCategory);
      }).timeout(aiTimeLimit);
    } on TimeoutException {
      return const AiOutcome(null);
    }
  }
}
