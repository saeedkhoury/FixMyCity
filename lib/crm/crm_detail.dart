/// One report in the CRM: photos, reporter, location, description, AI
/// suggestion, status update with note or reason, hide/show in City Reports
/// and the full history (FR-44 to FR-51, FR-58, FR-70).
library;

import 'package:flutter/material.dart';

import '../data/report_gateway.dart';
import '../data/report_repository.dart';
import '../domain/models.dart';
import '../domain/rules.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../ui/screens/operator_screens.dart';
import '../ui/priority_widgets.dart';
import '../ui/screens/report_detail_screen.dart';
import '../ui/widgets.dart';
import '../ui/glass_button.dart';

const double _photoSize = 140;

class CrmReportDetail extends StatefulWidget {
  const CrmReportDetail({
    super.key,
    required this.reportId,
    required this.onOpenReport,
  });
  final String reportId;

  /// Opens a duplicate (or the original) in the console.
  final ValueChanged<String> onOpenReport;

  @override
  State<CrmReportDetail> createState() => _CrmReportDetailState();
}

class _CrmReportDetailState extends State<CrmReportDetail> {
  final _note = TextEditingController();
  final _reason = TextEditingController();
  ReportStatus? _next;
  String? _error;
  bool _saving = false;

  /// The version the Operator is looking at (FR-50).
  int? _seenVersion;

  @override
  void dispose() {
    _note.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save(AppState state, Report report) async {
    final s = state.strings;
    if (_next == null) {
      setState(() => _error = s.t('upd.chooseNext'));
      return;
    }
    if (_next == ReportStatus.rejected && !hasText(_reason.text)) {
      setState(() => _error = s.t('op.reasonRequired'));
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final updated = await state.gateway.changeStatus(
        state.user!,
        report.id,
        seenVersion: _seenVersion ?? report.version,
        to: _next!,
        note: _note.text,
        reason: _reason.text,
      );
      _seenVersion = updated.version;
      _note.clear();
      _reason.clear();
      _next = null;
      if (mounted) showMessage(context, s.t('op.saved'));
    } on RepoException catch (e) {
      // FR-50: refused; show the current state before trying again.
      _seenVersion = null;
      if (mounted) {
        showMessage(
          context,
          e.error == RepoError.staleReport
              ? s.t('op.stale')
              : s.t('common.notAllowed'),
        );
      }
    } on GatewayOfflineException {
      if (mounted) showMessage(context, s.t('common.offline'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _hideOrShow(AppState state, Report report) async {
    final s = state.strings;
    String? reason;
    if (!report.hidden) {
      reason = await showDialog<String>(
        context: context,
        builder: (_) => const HideReasonDialog(),
      );
      if (reason == null) return;
    }
    try {
      final updated = await state.gateway.setHidden(
        state.user!,
        report.id,
        hidden: !report.hidden,
        reason: reason,
      );
      if (mounted) setState(() => _seenVersion = updated.version);
    } on RepoException {
      if (mounted) showMessage(context, s.t('common.notAllowed'));
    } on GatewayOfflineException {
      if (mounted) showMessage(context, s.t('common.offline'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final s = state.strings;
    final user = state.user;
    if (user == null) return const SizedBox.shrink();
    final Report report;
    try {
      report = state.repository.reportFor(user, widget.reportId);
    } on RepoException {
      return Center(child: Text(s.t('crm.noMatch')));
    }
    _seenVersion ??= report.version;
    final all = state.repository.allReports(user);
    final fromReporter = all.where((r) => r.ownerId == report.ownerId).length;
    return ListView(
      padding: const EdgeInsetsDirectional.all(20),
      children: [
        _Header(report: report),
        const SizedBox(height: 14),
        IssueSummaryCard(report: report, onOpen: widget.onOpenReport),
        _Photos(report: report),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailRow(
                icon: Icons.person_outline,
                label: s.t('crm.colReporter'),
                value:
                    '${userText(report.ownerName)}\n'
                    '${s.t('crm.reporterCount', {'n': fromReporter})}',
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 30),
                child: Text(
                  s.t('crm.privacy'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              DetailRow(
                icon: Icons.schedule,
                label: s.t('crm.colSubmitted'),
                value: s.dateTime(report.submittedAt),
              ),
              _LocationBlock(report: report),
              DetailRow(
                icon: Icons.notes,
                label: s.t('detail.description'),
                value: report.description.isEmpty
                    ? s.t('detail.noDescription')
                    : userText(report.description),
              ),
              DetailRow(
                icon: Icons.auto_awesome_outlined,
                label: s.t('crm.ai'),
                value: report.ai.suggested == null
                    ? s.t('op.aiNone')
                    : s.t('op.aiWas', {
                        'cat': s.category(report.ai.suggested!),
                      }),
              ),
              DetailRow(
                icon: Icons.public,
                label: s.t('op.public'),
                child: Wrap(
                  spacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(report.hidden ? s.t('common.no') : s.t('common.yes')),
                    TextButton.icon(
                      onPressed: () => _hideOrShow(state, report),
                      icon: Icon(
                        report.hidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      label: Text(
                        report.hidden ? s.t('op.show') : s.t('op.hide'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        _actions(context, state, report, all),
        SectionLabel(s.t('detail.history')),
        HistoryList(report: report),
      ],
    );
  }

  Widget _actions(
    BuildContext context,
    AppState state,
    Report report,
    List<Report> all,
  ) {
    final s = state.strings;
    final options = nextStatuses(report.status);
    if (options.isEmpty) {
      return InfoBox(text: s.t('op.final'), icon: Icons.lock_outline);
    }
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.t('op.update'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Text(
            s.t('crm.nextStatus'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final option in options)
                GlassPill(
                  label: s.status(option),
                  selected: _next == option,
                  onSelected: () => setState(() {
                    _next = option;
                    _error = null;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _note,
            maxLength: maxTextLength,
            maxLines: 2,
            decoration: InputDecoration(labelText: s.t('upd.note')),
          ),
          if (_next == ReportStatus.rejected) ...[
            _DuplicatePicker(
              report: report,
              all: all,
              onPicked: (id) => setState(
                () => _reason.text = s.t('crm.duplicateReason', {'id': id}),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _reason,
              maxLength: maxTextLength,
              maxLines: 2,
              decoration: InputDecoration(labelText: s.t('upd.reason')),
            ),
          ],
          if (_error != null) FieldError(_error!),
          const SizedBox(height: 8),
          PrimaryButton(
            label: s.t('common.save'),
            icon: Icons.check,
            onPressed: _saving ? null : () => _save(state, report),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '${reportLabel(report.id)} · ${s.category(report.category)}',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        StatusChip(report.status),
        if (report.ai.accepted)
          Chip(
            visualDensity: VisualDensity.compact,
            avatar: const Icon(Icons.auto_awesome, size: 16),
            label: Text(s.t('op.aiSuggested')),
          ),
      ],
    );
  }
}

class _Photos extends StatelessWidget {
  const _Photos({required this.report});
  final Report report;

  void _open(BuildContext context, ReportPhoto photo) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(12),
          child: LayoutBuilder(
            builder: (context, c) {
              final side = c.maxWidth.clamp(200, 640).toDouble();
              return PhotoTile(photo: photo, size: side);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.t('crm.photos', {'n': report.photos.length}),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final photo in report.photos)
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _open(context, photo),
                child: PhotoTile(photo: photo, size: _photoSize),
              ),
          ],
        ),
      ],
    );
  }
}

class _LocationBlock extends StatelessWidget {
  const _LocationBlock({required this.report});
  final Report report;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final lines = <String>[
      if (report.locationText != null)
        '${s.t('crm.typed')}: ${userText(report.locationText!)}',
      if (report.coordinates != null)
        '${s.t('crm.detected')}: ${report.coordinates}',
    ];
    return Column(
      children: [
        DetailRow(
          icon: Icons.place_outlined,
          label: s.t('detail.location'),
          value: lines.join('\n'),
        ),
        DetailRow(
          icon: Icons.signpost_outlined,
          label: s.t('detail.street'),
          value: userText(report.streetOrArea),
        ),
      ],
    );
  }
}

/// FRD v2.0 decision: a duplicate is rejected with the reason
/// "Duplicate of report #…". Lists other reports, same category first.
class _DuplicatePicker extends StatelessWidget {
  const _DuplicatePicker({
    required this.report,
    required this.all,
    required this.onPicked,
  });

  final Report report;
  final List<Report> all;
  final ValueChanged<String> onPicked;

  @override
  Widget build(BuildContext context) {
    final Strings s = AppScope.of(context).strings;
    final others = all.where((r) => r.id != report.id).toList()
      ..sort((a, b) {
        final aSame = a.category == report.category ? 0 : 1;
        final bSame = b.category == report.category ? 0 : 1;
        return aSame.compareTo(bSame);
      });
    if (others.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 4),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        hint: Text(s.t('crm.duplicateOf')),
        items: [
          for (final r in others)
            DropdownMenuItem(
              value: r.id,
              child: Text(
                '${reportLabel(r.id)} · ${s.category(r.category)} · '
                '${userText(r.streetOrArea)}',
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: (id) {
          if (id != null) onPicked(id);
        },
      ),
    );
  }
}
