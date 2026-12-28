/// App-wide state: who is signed in, the language, AI consent and the
/// "Updated" markers. Screens read it through [AppScope].
library;

import 'dart:async';

import 'package:flutter/widgets.dart';

import '../data/ai_service.dart';
import '../data/auth_service.dart';
import '../data/location_service.dart';
import '../data/report_gateway.dart';
import '../data/report_repository.dart';
import '../domain/models.dart';
import '../domain/rules.dart';
import '../l10n/strings.dart';

class AppState extends ChangeNotifier {
  AppState({
    required this.gateway,
    required this.auth,
    required this.ai,
    LocationService? deviceLocation,
    this._useDemoPosition = true,
    AppLanguage language = AppLanguage.en,
    Map<String, int> seenStatusCounts = const {},
  }) : _deviceLocation = deviceLocation ?? DeviceLocationService(),
       _seen = Map.of(seenStatusCounts) {
    _language = language;
    gateway.addListener(notifyListeners);
  }

  /// Where reports are read from and written to (local or demo server).
  final ReportGateway gateway;

  /// The synchronous read model the screens use.
  ReportRepository get repository => gateway.cache;
  final AuthService auth;
  final AiGuard ai; // every provider fails the same way (FR-29)

  late AppLanguage _language;
  AppUser? _user;
  bool _aiEnabled = true;
  bool _aiExplanationAccepted = false;
  final LocationService _deviceLocation;
  bool _useDemoPosition;

  /// Report id to the number of status entries the owner has seen (FR-36).
  final Map<String, int> _seen;

  /// Report id to the status its owner last saw of the problem it was joined
  /// to.
  final Map<String, ReportStatus> _seenOriginal = {};

  AppLanguage get language => _language;
  Strings get strings => Strings(_language);
  AppUser? get user => _user;
  bool get isGuest => _user == null;
  bool get isOperator => _user?.role == UserRole.operator;
  bool get isResident => _user?.role == UserRole.resident;
  bool get aiEnabled => _aiEnabled;
  bool get aiExplanationAccepted => _aiExplanationAccepted;
  bool get aiServiceAvailable => ai.available;

  /// Demo control: a fixed place in Tiberias instead of the real position,
  /// because reports are accepted only there.
  bool get useDemoPosition => _useDemoPosition;
  LocationService get location =>
      _useDemoPosition ? const SimulatedLocationService() : _deviceLocation;

  /// FR-07: applies to every screen at once, without signing out.
  void setLanguage(AppLanguage language) {
    _language = language;
    notifyListeners();
  }

  void signedIn(AppUser user) {
    _user = user;
    _resetAiConsent();
    gateway.setViewer(user);
    notifyListeners();
  }

  /// FR-03: back to Guest; nothing private stays visible.
  void signOut() {
    _user = null;
    _resetAiConsent();
    gateway.setViewer(null);
    notifyListeners();
  }

  /// FR-06. Returns false when the name is not 2 to 40 characters.
  bool rename(String displayName) {
    final current = _user;
    if (current == null) return false;
    final updated = auth.rename(current, displayName);
    if (updated == null) return false;
    _user = updated;
    notifyListeners();
    // The reporter name Operators see follows (FR-06, FR-44).
    unawaited(
      gateway
          .renameOwner(updated)
          .catchError(
            (Object e) => debugPrint('Display name not synced yet: $e'),
          ),
    );
    return true;
  }

  /// AI consent belongs to one account: every sign-in starts with AI on
  /// and the explanation not yet accepted (FR-23(1)).
  void _resetAiConsent() {
    _aiEnabled = true;
    _aiExplanationAccepted = false;
  }

  /// FR-08, FR-23(1): switching back on asks for the explanation again.
  void setAiEnabled(bool enabled) {
    _aiEnabled = enabled;
    if (enabled) _aiExplanationAccepted = false;
    notifyListeners();
  }

  /// FR-23(4): Decline switches AI suggestions off.
  void answerAiExplanation({required bool accepted}) {
    _aiExplanationAccepted = accepted;
    if (!accepted) _aiEnabled = false;
    notifyListeners();
  }

  void setAiServiceAvailable(bool available) {
    ai.available = available;
    notifyListeners();
  }

  void setUseDemoPosition(bool value) {
    _useDemoPosition = value;
    notifyListeners();
  }

  /// Refresh: every screen shows the stored data (FR-37).
  void reportsChanged() {
    notifyListeners();
    unawaited(gateway.refresh());
  }

  /// Number of entries that set a status: the creation and every status
  /// change made by an Operator. A Resident's own change (Withdraw) is not
  /// counted, so it never adds an "Updated" marker (FR-36, D-142).
  static int statusCount(Report r) => r.history
      .where(
        (h) =>
            h.kind == HistoryKind.created ||
            (h.kind == HistoryKind.statusChange &&
                h.actor == HistoryActor.operator),
      )
      .length;

  bool isUpdated(Report r) =>
      (_seen[r.id] ?? 0) < statusCount(r) || _originalMoved(r);

  /// The problem this report was joined to has another status than its owner
  /// last saw. Joined by an Operator and never seen: news only when it differs
  /// from the report's own status.
  bool _originalMoved(Report r) {
    final status = followedStatus(r);
    return status != null && status != (_seenOriginal[r.id] ?? r.status);
  }

  void _remember(Report r) {
    _seen[r.id] = statusCount(r);
    final status = followedStatus(r);
    if (status != null) _seenOriginal[r.id] = status;
  }

  int get updatedCount {
    final current = _user;
    if (current == null || current.role != UserRole.resident) return 0;
    return repository.myReports(current).where(isUpdated).length;
  }

  /// A Resident's own new report starts as seen.
  void markCreated(Report r) {
    _remember(r);
    notifyListeners();
  }

  @override
  void dispose() {
    gateway.removeListener(notifyListeners);
    super.dispose();
  }

  /// FR-36: opening a report removes its marker.
  void markSeen(Report r) {
    if (!isResident || r.ownerId != _user?.id) return;
    if (!isUpdated(r)) return;
    _remember(r);
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
