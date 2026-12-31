/// The New Report form's logic (SCR-06), kept out of the widget so the AI
/// rules FR-24 to FR-30 and validation FR-17 can be unit-tested.
library;

import 'package:flutter/foundation.dart';

import '../data/ai_service.dart';
import '../domain/models.dart';
import '../domain/rules.dart';

enum AiPhase { idle, running, suggested, none }

class NewReportController extends ChangeNotifier {
  NewReportController({
    required this.ai,
    required this.aiAllowed,
    DateTime Function()? clock,
    String? submissionId,
    this.original,
  }) : _clock = clock ?? DateTime.now,
       submissionId =
           submissionId ?? 'S-${DateTime.now().microsecondsSinceEpoch}' {
    final report = original;
    if (report == null) return;
    _photos.addAll(report.photos);
    _category = report.category;
    _typedLocation = report.locationText;
    _coordinates = report.coordinates;
    _positionFromMap = report.positionFromMap;
    _streetOrArea = report.streetOrArea;
    _description = report.description;
  }

  /// The report being corrected (FR-39); null for a new report.
  final Report? original;

  final AiService ai;

  /// True when AI suggestions are on and the explanation was accepted.
  final bool Function() aiAllowed;
  final DateTime Function() _clock;

  /// Same id on every retry of this form (FR-19).
  final String submissionId;

  final List<ReportPhoto> _photos = [];
  ReportCategory? _category;
  bool _categoryFromAi = false;
  ReportCategory? _suggestion;
  DateTime? _suggestedAt;
  AiPhase _aiPhase = AiPhase.idle;
  int _analyses = 0;
  bool _firstPhotoChangedSinceAnalysis = false;
  int _aiToken = 0;
  String? _coordinates;
  bool _positionFromMap = false;
  String? _typedLocation;
  String _streetOrArea = '';
  bool _streetFromPosition = false;
  String _description = '';
  Set<DraftField> _errors = const {};

  /// The Resident's "same problem" answer, with the category and street it
  /// was given for.
  ({String? id, ReportCategory? category, String street})? _duplicateAnswer;

  List<ReportPhoto> get photos => List.unmodifiable(_photos);
  ReportCategory? get category => _category;
  bool get categoryFromAi => _categoryFromAi;
  ReportCategory? get suggestion => _suggestion;
  AiPhase get aiPhase => _aiPhase;
  int get analyses => _analyses;
  String? get coordinates => _coordinates;

  /// The position was chosen on the map, not found by the device.
  bool get positionFromMap => _positionFromMap;
  String? get typedLocation => _typedLocation;
  String get streetOrArea => _streetOrArea;
  bool get streetFromPosition => _streetFromPosition;
  String get description => _description;
  Set<DraftField> get errors => _errors;

  /// The existing problem this report was joined to (null: a new problem).
  /// It counts only for the category and street it was found for, however
  /// those changed since (typed, detected, or a new AI suggestion).
  String? get duplicateOf {
    final answer = _duplicateAnswer;
    if (answer == null ||
        answer.category != _category ||
        answer.street != _streetOrArea.trim()) {
      return null;
    }
    return answer.id;
  }

  bool get canAddPhoto => _photos.length < maxPhotos;

  /// AC-13.5 (DP-06): true when the form holds entries that were not
  /// submitted, so leaving it needs a confirmation. While editing: true when
  /// something differs from the stored report.
  bool get hasUnsentContent {
    final before = original;
    if (before != null) return editedFields(before, toDraft()).isNotEmpty;
    return _photos.isNotEmpty ||
        _category != null ||
        _coordinates != null ||
        hasText(_typedLocation) ||
        hasText(_streetOrArea) ||
        hasText(_description);
  }

  /// FR-28: a second analysis only on request, only when no category is
  /// selected and the first gave none or the first photo has changed.
  bool get canRetryAi =>
      aiAllowed() &&
      _photos.isNotEmpty &&
      _analyses < maxAiAnalyses &&
      _category == null &&
      _aiPhase != AiPhase.running &&
      (_aiPhase == AiPhase.none || _firstPhotoChangedSinceAnalysis);

  void addPhoto(ReportPhoto photo) {
    if (!canAddPhoto) return;
    _photos.add(photo);
    if (_photos.length == 1) _onFirstPhotoChanged();
    _clearError(DraftField.photo);
    notifyListeners();
  }

  void replacePhoto(int index, ReportPhoto photo) {
    _photos[index] = photo;
    if (index == 0) _onFirstPhotoChanged();
    notifyListeners();
  }

  void removePhoto(int index) {
    _photos.removeAt(index);
    if (index == 0) _onFirstPhotoChanged();
    notifyListeners();
  }

  /// FR-30 and DP-02: clear the old suggestion and an accepted category,
  /// discard late results, keep a manual category; FR-24: the first photo
  /// starts the first analysis automatically.
  void _onFirstPhotoChanged() {
    final hadAnalysis = _analyses > 0;
    _aiToken++;
    _suggestion = null;
    _suggestedAt = null;
    if (_categoryFromAi) {
      _category = null;
      _categoryFromAi = false;
    }
    _aiPhase = AiPhase.idle;
    if (hadAnalysis) _firstPhotoChangedSinceAnalysis = true;
    if (_photos.isNotEmpty && _analyses == 0 && aiAllowed()) _runAi();
  }

  void retryAi() {
    if (canRetryAi) _runAi();
  }

  Future<void> _runAi() async {
    final token = ++_aiToken;
    _analyses++;
    _firstPhotoChangedSinceAnalysis = false;
    _aiPhase = AiPhase.running;
    notifyListeners();
    final outcome = await ai.suggestCategory(_photos.first);
    // A result for an earlier photo (FR-30), or the form was closed.
    if (_disposed || token != _aiToken) return;
    _suggestion = outcome.category;
    _suggestedAt = outcome.hasSuggestion ? _clock() : null;
    _aiPhase = outcome.hasSuggestion ? AiPhase.suggested : AiPhase.none;
    notifyListeners();
  }

  /// FR-26: the suggestion becomes the category only on Accept, and never
  /// replaces a category the Resident has already chosen.
  void acceptSuggestion() {
    if (_suggestion == null) return;
    if (_category != null && !_categoryFromAi) return;
    _category = _suggestion;
    _categoryFromAi = true;
    _clearError(DraftField.category);
    notifyListeners();
  }

  /// The Resident chose "same problem" (or "different problem" with null).
  /// A warning only: it never blocks a submission.
  void setDuplicateOf(String? id) {
    _duplicateAnswer = (
      id: id,
      category: _category,
      street: _streetOrArea.trim(),
    );
    notifyListeners();
  }

  void selectCategory(ReportCategory category) {
    _category = category;
    _categoryFromAi = false; // a manual choice, recorded as such (FR-32)
    _clearError(DraftField.category);
    notifyListeners();
  }

  /// FR-14; FR-68 fills the street from the position when it is known,
  /// otherwise the Resident types it.
  void useDetectedPosition(String coordinates, String? street) {
    _coordinates = coordinates;
    _positionFromMap = false;
    if (hasText(street) && !hasText(_streetOrArea)) {
      _streetOrArea = street!;
      _streetFromPosition = true;
      _clearError(DraftField.streetOrArea);
    }
    _clearError(DraftField.location);
    notifyListeners();
  }

  /// What the Resident confirmed on Set Location: a typed text (FR-15), a pin
  /// on the map (FR-21) or both. A street that the device's position filled
  /// in stays when the pin moves; the Resident can correct it.
  void setLocation({required String? text, required String? coordinates}) {
    _typedLocation = cleanText(text);
    if (coordinates == null) {
      clearDetectedPosition();
    } else if (coordinates != _coordinates) {
      _coordinates = coordinates;
      _positionFromMap = true;
    }
    _clearError(DraftField.location);
    notifyListeners();
  }

  /// Removes the position (and the street it filled in), so the
  /// Resident can detect it again or rely on the typed location (FR-15).
  void clearDetectedPosition() {
    if (_coordinates == null) return;
    _coordinates = null;
    _positionFromMap = false;
    if (_streetFromPosition) {
      _streetOrArea = '';
      _streetFromPosition = false;
    }
    notifyListeners();
  }

  void setStreetOrArea(String value) {
    _streetOrArea = value;
    _streetFromPosition = false;
    if (hasText(value)) _clearError(DraftField.streetOrArea);
    notifyListeners();
  }

  void setDescription(String value) {
    _description = value;
    notifyListeners();
  }

  ReportDraft toDraft() => ReportDraft(
    submissionId: submissionId,
    photos: List.of(_photos),
    category: _category,
    locationText: _typedLocation,
    coordinates: _coordinates,
    positionFromMap: _positionFromMap,
    streetOrArea: _streetOrArea,
    description: _description,
    duplicateOf: duplicateOf,
    ai: AiRecord(
      suggested: _suggestion,
      suggestedAt: _suggestedAt,
      accepted: _categoryFromAi,
    ),
  );

  /// FR-17: names every missing item and keeps everything already entered.
  bool validate() {
    _errors = validateDraft(toDraft());
    notifyListeners();
    return _errors.isEmpty;
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    _aiToken++;
    super.dispose();
  }

  void _clearError(DraftField field) {
    if (_errors.contains(field)) _errors = {..._errors}..remove(field);
  }
}
