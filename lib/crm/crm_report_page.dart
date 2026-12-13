/// One report in the CRM, laid out as in the reference: photos, location and
/// reporter on the left; description, details and related duplicates in the
/// middle; timeline, notes and actions on the right. Tabs switch to the
/// duplicate management, the history and the location.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/report_repository.dart';
import '../domain/models.dart';
import '../domain/service_area.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/screens/report_detail_screen.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'crm_actions.dart';
import 'crm_data.dart';
import 'crm_duplicates.dart';
import 'crm_map.dart';
import 'crm_nav.dart';
import 'crm_widgets.dart';
import '../ui/glass_button.dart';

class CrmReportPage extends StatefulWidget {
  const CrmReportPage({
    super.key,
    required this.reportId,
    required this.initialTab,
    required this.nav,
    required this.onBack,
  });

  final String reportId;
  final ReportTab initialTab;
  final CrmNav nav;
  final VoidCallback onBack;

  @override
  State<CrmReportPage> createState() => _CrmReportPageState();
}

class _CrmReportPageState extends State<CrmReportPage> {
  late ReportTab _tab = widget.initialTab;
  int _photo = 0;

  /// The version seen when the page opened or after our own change (FR-50).
  int? _seenVersion;

  Future<void> _updateStatus(Report report) async {
    final saved = await showStatusDialog(
      context,
      report,
      seenVersion: _seenVersion ?? report.version,
    );
    // After a save or a conflict the Operator sees the current state again.
    if (mounted) setState(() => _seenVersion = saved?.version);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink();
    final Report report;
    final List<Report> all;
    try {
      report = state.repository.reportFor(user, widget.reportId);
      all = state.repository.allReports(user);
    } on RepoException {
      return Center(child: Text(s.t('crm.noMatch')));
    }
    _seenVersion ??= report.version;
    final dupCount = all.where((r) => r.duplicateOf == report.id).length;
    final original = report.duplicateOf == null
        ? report
        : all.firstWhere(
            (r) => r.id == report.duplicateOf,
            orElse: () => report,
          );
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
      children: [
        _header(context, s, report),
        Wrap(
          spacing: 8,
          children: [
            for (final t in ReportTab.values)
              GlassPill(
                label: t == ReportTab.duplicates
                    ? s.t('detail.tabDuplicates', {'n': dupCount})
                    : s.t('crm.rtab.${t.name}'),
                selected: _tab == t,
                onSelected: () => setState(() => _tab = t),
              ),
          ],
        ),
        const SizedBox(height: 12),
        switch (_tab) {
          ReportTab.overview => _overview(context, s, report, all),
          ReportTab.duplicates => DuplicateManagement(
            original: original,
            all: all,
            nav: widget.nav,
          ),
          ReportTab.history => _historyTab(s, report, all),
          ReportTab.location => _locationTab(s, report, all),
        },
      ],
    );
  }

  Widget _header(BuildContext context, Strings s, Report report) {
    return AppCard(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 18,
        runSpacing: 10,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Palette.navy,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              categoryIcon(report.category),
              color: Colors.white,
              size: 30,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${s.category(report.category)} – ${userText(report.streetOrArea)}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${s.t('crm.reportId')}: '),
                  Text(
                    reportLabel(report.id),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  IconButton(
                    tooltip: s.t('crm.copyId'),
                    iconSize: 18,
                    onPressed: () {
                      Clipboard.setData(
                        ClipboardData(text: reportLabel(report.id)),
                      );
                      showMessage(context, s.t('crm.copied'));
                    },
                    icon: const Icon(Icons.copy),
                  ),
                ],
              ),
            ],
          ),
          Chip(
            avatar: Icon(
              report.isDuplicate ? Icons.link : Icons.workspace_premium,
              size: 18,
            ),
            label: Text(
              report.isDuplicate
                  ? s.t('crm.duplicateOfBadge', {
                      'id': reportLabel(report.duplicateOf!),
                    })
                  : s.t('crm.originalReport'),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                s.t('crm.currentStatus'),
                style: const TextStyle(
                  fontSize: 12,
                  color: Palette.textSecondary,
                ),
              ),
              InkWell(
                onTap: () => _updateStatus(report),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StatusChip(report.status),
                    const Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calendar_today_outlined),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.t('crm.colSubmitted'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Palette.textSecondary,
                    ),
                  ),
                  Text(s.dateTime(report.submittedAt)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _overview(
    BuildContext context,
    Strings s,
    Report report,
    List<Report> all,
  ) {
    final left = Column(
      children: [
        _photos(s, report),
        _locationCard(context, s, report, all),
        _reporter(s, report, all),
      ],
    );
    final middle = Column(
      children: [
        CrmPanel(
          title: s.t('detail.description'),
          icon: Icons.description_outlined,
          child: Text(
            report.description.isEmpty
                ? s.t('detail.noDescription')
                : userText(report.description),
          ),
        ),
        _details(s, report),
        _related(s, report, all),
      ],
    );
    final right = Column(
      children: [
        _timeline(s, report),
        _notes(s, report),
        _actions(context, s, report, all),
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 1000) {
          return Column(children: [left, middle, right]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 4, child: left),
            const SizedBox(width: 14),
            Expanded(flex: 4, child: middle),
            const SizedBox(width: 14),
            Expanded(flex: 3, child: right),
          ],
        );
      },
    );
  }

  Widget _photos(Strings s, Report report) {
    final index = _photo.clamp(0, report.photos.length - 1);
    return CrmPanel(
      title: s.t('crm.photos', {'n': report.photos.length}),
      icon: Icons.photo_outlined,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) =>
                  PhotoTile(photo: report.photos[index], size: c.maxWidth),
            ),
          ),
          if (report.photos.length > 1) ...[
            const SizedBox(width: 8),
            Column(
              children: [
                for (final (i, p) in report.photos.indexed)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 8),
                    child: InkWell(
                      onTap: () => setState(() => _photo = i),
                      child: PhotoTile(photo: p, size: 64),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _locationCard(
    BuildContext context,
    Strings s,
    Report report,
    List<Report> all,
  ) {
    final p = reportPoint(report);
    return CrmPanel(
      title: s.t('detail.location'),
      icon: Icons.place_outlined,
      trailing: p == null
          ? null
          : TextButton.icon(
              icon: const Icon(Icons.open_in_new, size: 16),
              label: Text(s.t('crm.openInMaps')),
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(
                    text:
                        'https://www.openstreetmap.org/?mlat=${p.lat}&mlon=${p.lng}',
                  ),
                );
                showMessage(context, s.t('crm.mapLinkCopied'));
              },
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            userText(report.locationText ?? report.streetOrArea),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (report.coordinates != null)
            Text('${s.t('crm.detected')}: ${report.coordinates}'),
          const SizedBox(height: 8),
          if (isOnMap(report, areaOf(AppScope.of(context).user)))
            CityMap(
              reports: [report],
              height: 170,
              selectedId: report.id,
              onOpenReport: (_) {},
            )
          else
            Text(s.t('crm.noGps')),
        ],
      ),
    );
  }

  Widget _reporter(Strings s, Report report, List<Report> all) {
    final n = all.where((r) => r.ownerId == report.ownerId).length;
    final name = report.ownerName.trim();
    return CrmPanel(
      title: s.t('crm.reporterDetails'),
      icon: Icons.person_outline,
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Palette.tint,
            child: Text(
              name.isEmpty ? '?' : name.characters.first.toUpperCase(),
              style: const TextStyle(
                color: Palette.text,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userText(name),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
                Text(s.t('crm.resident')),
                Text(s.t('crm.reporterCount', {'n': n})),
                Text(
                  s.t('crm.privacy'),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _details(Strings s, Report report) {
    Widget row(IconData icon, String label, Widget value) => Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Palette.text),
          const SizedBox(width: 10),
          Expanded(flex: 2, child: Text(label)),
          Expanded(flex: 3, child: value),
        ],
      ),
    );
    return CrmPanel(
      title: s.t('crm.details'),
      icon: Icons.info_outline,
      child: Column(
        children: [
          row(
            Icons.category_outlined,
            s.t('detail.category'),
            Text(
              s.category(report.category),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          row(
            Icons.place_outlined,
            s.t('crm.area'),
            Text(
              userText(report.streetOrArea),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          row(
            Icons.visibility_outlined,
            s.t('crm.visibility'),
            Text(
              report.hidden ? s.t('crm.hiddenLabel') : s.t('crm.publicLabel'),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          row(
            Icons.auto_awesome_outlined,
            s.t('crm.ai'),
            Row(
              children: [
                Flexible(
                  child: Text(
                    report.ai.suggested == null
                        ? s.t('op.aiNone')
                        : s.category(report.ai.suggested!),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                if (report.ai.accepted)
                  const Padding(
                    padding: EdgeInsetsDirectional.only(start: 6),
                    child: Icon(
                      Icons.check_circle,
                      color: Color(0xFF22B14C),
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _related(Strings s, Report report, List<Report> all) {
    final root = report.duplicateOf ?? report.id;
    final group = all.where((r) => r.duplicateOf == root).toList();
    final originalReport = all.where((r) => r.id == root);
    final shown = [
      if (report.isDuplicate) ...originalReport,
      ...group.where((r) => r.id != report.id),
    ];
    return CrmPanel(
      title: s.t('crm.relatedDuplicates'),
      icon: Icons.link,
      child: Column(
        children: [
          Row(
            children: [
              _count(
                Icons.layers_outlined,
                '${group.length}',
                s.t('crm.duplicateReports'),
              ),
              const SizedBox(width: 10),
              _count(
                Icons.people_outline,
                '${group.length + 1}',
                s.t('crm.totalReports'),
                note: s.t('crm.oneOriginalPlus', {'n': group.length}),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (shown.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.all(8),
              child: Text(s.t('crm.noDuplicates')),
            ),
          for (final r in shown)
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => widget.nav.openReport(r.id),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
                child: Row(
                  children: [
                    PhotoTile(photo: r.photos.first, size: 52),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                reportLabel(r.id),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                r.id == root
                                    ? s.t('crm.originalReport')
                                    : s.t('detail.duplicateChip'),
                                style: const TextStyle(
                                  color: Palette.blue,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${userText(r.streetOrArea)} · ${s.date(r.submittedAt)}',
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _count(IconData icon, String value, String label, {String? note}) =>
      Expanded(
        child: Container(
          padding: const EdgeInsetsDirectional.all(12),
          decoration: BoxDecoration(
            color: Palette.tint,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, color: Palette.blue, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    Text(label, style: const TextStyle(fontSize: 12.5)),
                    if (note != null)
                      Text(note, style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  Widget _timeline(Strings s, Report report) => CrmPanel(
    title: s.t('crm.statusTimeline'),
    icon: Icons.schedule,
    child: HistoryTimeline(report: report),
  );

  Widget _notes(Strings s, Report report) {
    final notes = [
      for (final e in report.history.reversed)
        if (e.note != null &&
            e.kind != HistoryKind.linked &&
            e.kind != HistoryKind.unlinked)
          e,
    ];
    return CrmPanel(
      title: s.t('crm.operatorNotes'),
      icon: Icons.chat_bubble_outline,
      child: notes.isEmpty
          ? Text(s.t('crm.noNotes'))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final n in notes.take(3))
                  Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(userText(n.note!)),
                        Text(
                          '${s.t('detail.byOperator')} · ${s.dateTime(n.at)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _actions(
    BuildContext context,
    Strings s,
    Report report,
    List<Report> all,
  ) {
    return CrmPanel(
      title: s.t('crm.actions'),
      icon: Icons.bolt,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            label: s.t('crm.updateStatus'),
            icon: Icons.keyboard_arrow_down,
            onPressed: () => _updateStatus(report),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: report.isDuplicate
                      ? s.t('crm.unlinkDuplicate')
                      : s.t('crm.linkAsDuplicate'),
                  icon: report.isDuplicate ? Icons.link_off : Icons.link,
                  onPressed: () async {
                    if (report.isDuplicate) {
                      final root = all.firstWhere(
                        (r) => r.id == report.duplicateOf,
                      );
                      await confirmUnlink(
                        context,
                        reports: [report],
                        original: root,
                      );
                      return;
                    }
                    final target = await pickOriginal(
                      context,
                      report: report,
                      all: all,
                    );
                    if (target == null || !context.mounted) return;
                    await confirmLink(
                      context,
                      reports: [report],
                      original: target,
                    );
                  },
                ),
              ),
              PopupMenuButton<String>(
                tooltip: s.t('crm.more'),
                onSelected: (_) => hideOrShow(context, report),
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'visibility',
                    child: Text(
                      report.hidden ? s.t('op.show') : s.t('op.hide'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _historyTab(Strings s, Report report, List<Report> all) {
    final root = report.duplicateOf ?? report.id;
    final rootReport = all.firstWhere(
      (r) => r.id == root,
      orElse: () => report,
    );
    return Column(
      children: [
        CrmPanel(
          title: s.t('crm.duplicateHistory'),
          icon: Icons.history,
          child: _dupEvents(s, rootReport, all),
        ),
        CrmPanel(
          title: s.t('crm.statusTimeline'),
          icon: Icons.schedule,
          child: HistoryTimeline(report: report),
        ),
      ],
    );
  }

  Widget _dupEvents(Strings s, Report root, List<Report> all) {
    final events = [
      for (final r in all)
        for (final e in r.history)
          if ((e.kind == HistoryKind.linked ||
                  e.kind == HistoryKind.unlinked) &&
              e.note == root.id)
            (r, e),
    ]..sort((a, b) => b.$2.at.compareTo(a.$2.at));
    if (events.isEmpty) return Text(s.t('crm.noDuplicates'));
    return Column(
      children: [
        for (final (r, e) in events)
          ListTile(
            leading: Icon(
              e.kind == HistoryKind.linked ? Icons.link : Icons.link_off,
              color: Palette.blue,
            ),
            title: Text(
              e.kind == HistoryKind.linked
                  ? s.t('crm.hist.linked', {
                      'id': reportLabel(r.id),
                      'orig': reportLabel(e.note ?? root.id),
                    })
                  : s.t('crm.hist.unlinked', {
                      'id': reportLabel(r.id),
                      'orig': reportLabel(e.note ?? root.id),
                    }),
            ),
            subtitle: Text('${s.dateTime(e.at)} · ${s.t('detail.byOperator')}'),
          ),
      ],
    );
  }

  Widget _locationTab(Strings s, Report report, List<Report> all) {
    final nearby = all
        .where(
          (r) =>
              r.streetOrArea.toLowerCase() == report.streetOrArea.toLowerCase(),
        )
        .toList();
    return CrmPanel(
      title: s.t('detail.location'),
      icon: Icons.place_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CityMap(
            reports: nearby,
            height: 360,
            selectedId: report.id,
            onOpenReport: widget.nav.openReport,
          ),
          const SizedBox(height: 10),
          Text(userText(report.locationText ?? report.streetOrArea)),
          Text(
            report.coordinates != null
                ? '${s.t('crm.detected')}: ${report.coordinates}'
                : s.t('crm.noGps'),
          ),
        ],
      ),
    );
  }
}

/// The status history as a vertical timeline, newest first.
class HistoryTimeline extends StatelessWidget {
  const HistoryTimeline({super.key, required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) => HistoryList(report: report, bare: true);
}
