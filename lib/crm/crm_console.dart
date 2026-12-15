/// The municipal CRM frame: navy sidebar, top bar and the page that is
/// open. It also watches the live sync, so a report sent from the app shows
/// up marked new, with a notification, within seconds.
library;

import 'dart:async';

import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_analytics.dart';
import 'crm_dashboard.dart';
import 'crm_duplicates.dart';
import 'crm_map_page.dart';
import 'crm_nav.dart';
import 'crm_queue.dart';
import 'crm_report_page.dart';
import 'crm_settings_pages.dart';
import 'crm_topbar.dart';
import 'crm_widgets.dart';

const double _wideLayout = 1100;
const double _sidebarWidth = 236;

class CrmConsole extends StatefulWidget {
  const CrmConsole({super.key});

  @override
  State<CrmConsole> createState() => _CrmConsoleState();
}

class _CrmConsoleState extends State<CrmConsole> {
  late final AppState _state;
  final Set<String> _knownIds = {};
  final Set<String> _newIds = {};
  bool _baselineTaken = false;
  CrmPage _page = CrmPage.dashboard;
  String? _openId;
  ReportTab _tab = ReportTab.overview;
  String _search = '';
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    _state = AppScope.read(context);
    _state.addListener(_onSync);
    _onSync();
    // Keeps "synced 3 s ago" current.
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    _state.removeListener(_onSync);
    super.dispose();
  }

  List<Report> get _all =>
      _state.isOperator ? _state.repository.allReports(_state.user!) : const [];

  /// Marks reports that arrived after the console opened and announces them.
  void _onSync() {
    final reports = _all;
    if (!_baselineTaken) {
      // Wait for this operator's first sync, or every report looks new.
      if (!_state.gateway.hasViewerData) return;
      _knownIds.addAll(reports.map((r) => r.id));
      _baselineTaken = true;
      return;
    }
    if (_state.gateway.hasViewerData && reports.isNotEmpty) {
      // After a demo reset the server reuses ids: forget what is gone.
      final present = {for (final r in reports) r.id};
      _knownIds.removeWhere((id) => !present.contains(id));
      _newIds.removeWhere((id) => !present.contains(id));
    }
    final arrived = reports.where((r) => !_knownIds.contains(r.id)).toList();
    if (arrived.isEmpty) return;
    _knownIds.addAll(arrived.map((r) => r.id));
    _newIds.addAll(arrived.map((r) => r.id));
    final s = _state.strings;
    for (final r in arrived) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          content: Text(
            s.t('crm.newReport', {
              'id': reportLabel(r.id),
              'name': userText(r.ownerName),
              'cat': s.category(r.category),
              'street': userText(r.streetOrArea),
            }),
          ),
          action: SnackBarAction(
            label: s.t('crm.open'),
            onPressed: () => _openReport(r.id),
          ),
        ),
      );
    }
  }

  void _goTo(CrmPage page) => setState(() {
    _page = page;
    _openId = null;
  });

  void _openReport(String id, {ReportTab tab = ReportTab.overview}) {
    setState(() {
      _openId = id;
      _tab = tab;
      _newIds.remove(id);
      _newIds.removeAll(
        _all.where((r) => r.duplicateOf == id).map((r) => r.id),
      );
    });
  }

  void _searchFor(String text) => setState(() {
    _search = text;
    _page = CrmPage.queue;
    _openId = null;
  });

  CrmNav get _nav =>
      CrmNav(goTo: _goTo, openReport: _openReport, search: _searchFor);

  Widget _body(List<Report> all) {
    final id = _openId;
    if (id != null) {
      return CrmReportPage(
        key: ValueKey(id),
        reportId: id,
        initialTab: _tab,
        nav: _nav,
        onBack: () => setState(() => _openId = null),
      );
    }
    return switch (_page) {
      CrmPage.dashboard => CrmDashboard(reports: all, nav: _nav),
      CrmPage.queue => CrmQueue(
        reports: all,
        newIds: _newIds,
        nav: _nav,
        initialSearch: _search,
      ),
      CrmPage.map => CrmMapPage(reports: all, nav: _nav),
      CrmPage.duplicates => CrmDuplicates(reports: all, nav: _nav),
      CrmPage.analytics => CrmAnalytics(reports: all),
      CrmPage.categories => CrmCategories(reports: all),
      CrmPage.users => CrmUsers(reports: all),
      CrmPage.settings => const CrmSettings(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final all = _all;
    final wide = MediaQuery.sizeOf(context).width >= _wideLayout;
    final sidebar = _Sidebar(
      page: _openId != null ? CrmPage.queue : _page,
      reports: all,
      onSelect: (p) {
        _goTo(p);
        if (!wide) Navigator.of(context).maybePop();
      },
    );
    return Scaffold(
      drawer: wide ? null : Drawer(child: sidebar),
      body: AppBackdrop(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (wide) SizedBox(width: _sidebarWidth, child: sidebar),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CrmTopBar(
                    page: _page,
                    reportOpen: _openId != null,
                    showMenu: !wide,
                    newCount: _newIds.length,
                    nav: _nav,
                    searchText: _search,
                    user: state.user,
                  ),
                  Expanded(child: _body(all)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.page,
    required this.reports,
    required this.onSelect,
  });

  final CrmPage page;
  final List<Report> reports;
  final ValueChanged<CrmPage> onSelect;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final live = AppScope.of(context).gateway.isLive;
    final newCount = reports
        .where((r) => r.status == ReportStatus.submitted)
        .length;
    final groups = reports
        .where((r) => r.duplicateOf != null)
        .map((r) => r.duplicateOf)
        .toSet()
        .length;
    Widget item(CrmPage p, IconData icon, int? badge) {
      final on = p == page;
      return Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 4),
        child: Semantics(
          button: true,
          selected: on,
          label: s.t('crm.nav.${p.name}'),
          onTap: () => onSelect(p),
          child: ExcludeSemantics(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => onSelect(p),
                child: Ink(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: on ? Palette.primary : null,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(icon, color: on ? Colors.white : Colors.white70),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          s.t('crm.nav.${p.name}'),
                          style: TextStyle(
                            color: on ? Colors.white : Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      if (badge != null && badge > 0) CountBadge(badge),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 20, 14, 14),
      decoration: const BoxDecoration(gradient: Palette.sidebar),
      // Scrolls on a short window instead of overflowing; the Spacer still
      // pushes the status card to the bottom on a tall one.
      child: LayoutBuilder(
        builder: (context, box) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: IntrinsicHeight(
              child: _sidebarColumn(s, live, item, newCount, groups),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sidebarColumn(
    Strings s,
    bool live,
    Widget Function(CrmPage, IconData, int?) item,
    int newCount,
    int groups,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: AppLogo(size: 76)),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            'FixMyCity',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 24,
            ),
          ),
        ),
        Center(
          child: Text(
            s.t('crm.title'),
            style: const TextStyle(color: Colors.white70),
          ),
        ),
        const SizedBox(height: 22),
        item(CrmPage.dashboard, Icons.home_outlined, null),
        item(CrmPage.queue, Icons.layers_outlined, newCount),
        item(CrmPage.map, Icons.map_outlined, null),
        item(CrmPage.duplicates, Icons.link, groups),
        item(CrmPage.analytics, Icons.bar_chart, null),
        item(CrmPage.categories, Icons.grid_view, null),
        item(CrmPage.users, Icons.people_outline, null),
        item(CrmPage.settings, Icons.settings_outlined, null),
        const Spacer(),
        Container(
          padding: const EdgeInsetsDirectional.all(12),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.t('crm.operations'),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'FixMyCity CRM v1.0',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 10,
                    color: live
                        ? const Color(0xFF3DDC84)
                        : const Color(0xFFFF6B6B),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      live ? s.t('crm.online') : s.t('crm.offlineShort'),
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// "Live · synced 2 s ago" or "Offline · retrying".
class SyncBadge extends StatelessWidget {
  const SyncBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final live = state.gateway.isLive;
    final last = state.gateway.lastSync;
    final seconds = last == null
        ? 0
        : DateTime.now().difference(last).inSeconds;
    final ago = seconds < 2
        ? s.t('crm.justNow')
        : s.t('crm.secondsAgo', {'n': seconds});
    final color = live ? const Color(0xFF1B6B3A) : Palette.error;
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: live ? const Color(0xFFDDF5E5) : const Color(0xFFFCE3E3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(live ? Icons.sync : Icons.sync_problem, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              live ? s.t('crm.live', {'time': ago}) : s.t('crm.offline'),
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
